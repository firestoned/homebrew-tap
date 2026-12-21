#!/usr/bin/env bash
# Keep the formulas at the latest release of their projects.
#
#   scripts/update.sh bump [formula...]
#       Point each formula at the latest release of its project, with the checksums from
#       the checksums.sha256 of that release. Prints the files it changed.
#   scripts/update.sh check [formula...]
#       brew style, brew audit --strict, then install and test each formula.
#   scripts/update.sh commit <file...>
#       Commit the files to $BRANCH, main unless set, through the API, so that GitHub signs the commit.
#
# Without formulas, every one in Formula/. The formulas are written here, and a release
# only gives the version and the checksums: no code of another repository is run.
set -euo pipefail

readonly TAP="${GITHUB_REPOSITORY:-firestoned/homebrew-tap}"
readonly BRANCH="${BRANCH:-main}"
# Where the release files of a formula are, and which release
readonly RELEASE_URL='https://github.com/([^/]+/[^/]+)/releases/download/([^/]+)/'

usage() {
    sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//' >&2
    exit 2
}

files() {
    if [ "$#" -eq 0 ]; then
        ls Formula/*.rb
        return
    fi
    local name
    for name in "$@"; do
        name="${name%.rb}"
        echo "Formula/${name##*/}.rb"
    done
}

# Point one formula at a release, and print it if that changed it.
bump_one() {
    local file="$1" repo tag latest sums tmp
    [[ "$(grep -m1 -oE "${RELEASE_URL}" "${file}")" =~ ${RELEASE_URL} ]] \
        || { echo "ERROR: ${file} has no URL of a GitHub release" >&2; return 1; }
    repo="${BASH_REMATCH[1]}"
    tag="${BASH_REMATCH[2]}"
    latest="$(gh release view -R "${repo}" --json tagName --jq .tagName)"
    if [ "${latest}" = "${tag}" ]; then
        echo "${file}: ${repo} ${tag} is the latest release" >&2
        return 0
    fi
    sums="$(mktemp)"
    tmp="$(mktemp)"
    gh release download "${latest}" -R "${repo}" -p checksums.sha256 -O "${sums}" --clobber
    # Every URL of the release gets the new tag, and the version in its file name if it
    # has one. The sha256 after it gets the checksum of that file.
    awk -v old="${tag}" -v new="${latest}" -v sums="${sums}" -v file="${file}" '
        BEGIN {
            while ((getline line < sums) > 0) {
                split(line, f, /[ \t*]+/)
                name = f[2]; sub(/^\.\//, "", name); sha[name] = f[1]
            }
            oldv = old; sub(/^v/, "", oldv); newv = new; sub(/^v/, "", newv)
        }
        /^[ \t]*url "/ && index($0, "/releases/download/" old "/") {
            gsub("/releases/download/" old "/", "/releases/download/" new "/")
            match($0, /\/[^\/"]+"/)
            asset = substr($0, RSTART + 1, RLENGTH - 2)
            renamed = asset; gsub(oldv, newv, renamed)
            sub(asset "\"", renamed "\"")
            if (!(renamed in sha)) {
                print "ERROR: " file ": the checksums of " new " have no " renamed > "/dev/stderr"
                failed = 1
            }
            want = sha[renamed]
            print; next
        }
        /^[ \t]*sha256 "/ && want != "" {
            sub(/"[0-9a-f]+"/, "\"" want "\""); want = ""
        }
        /^[ \t]*version "/ { sub(/"[^"]*"/, "\"" newv "\"") }
        { print }
        END { exit failed }
    ' "${file}" > "${tmp}" || { rm -f "${sums}" "${tmp}"; return 1; }
    # Into the file, which keeps its permissions
    cat "${tmp}" > "${file}"
    rm -f "${sums}" "${tmp}"
    echo "${file}: ${repo} ${tag} -> ${latest}" >&2
    echo "${file}"
}

bump() {
    local file
    for file in $(files "$@"); do
        bump_one "${file}"
    done
}

# Audit, install and test from a tap made of the files as they are now.
check() {
    local name="firestoned-check/tap" copy file formula
    local -a formulas=()
    copy="$(mktemp -d)"
    mkdir "${copy}/Formula"
    for file in $(files "$@"); do
        cp "${file}" "${copy}/Formula/"
        formula="$(basename "${file}" .rb)"
        formulas+=("${name}/${formula}")
    done
    brew style "${copy}"/Formula/*.rb
    git -C "${copy}" init -q
    git -C "${copy}" add Formula
    git -C "${copy}" -c user.name=check -c user.email=check@localhost -c commit.gpgsign=false \
        commit -qm check
    export HOMEBREW_NO_INSTALL_FROM_API=1 HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_ANALYTICS=1
    brew untap "${name}" >/dev/null 2>&1 || true
    brew tap "${name}" "${copy}"
    # Homebrew 7 loads a tap from elsewhere only when it is trusted
    if brew commands | grep -qx trust; then
        brew trust "${name}"
    fi
    local status=0
    brew audit --strict --online "${formulas[@]}" || status=1
    for formula in "${formulas[@]}"; do
        brew install "${formula}" && brew test "${formula}" || status=1
        brew uninstall "${formula}" >/dev/null 2>&1 || true
    done
    brew untap "${name}" >/dev/null
    rm -rf "${copy}"
    return "${status}"
}

commit() {
    [ "$#" -gt 0 ] || { echo "Nothing to commit."; return 0; }
    local head headline file
    # The commit the files were changed from: if the branch has moved since, GitHub
    # refuses the commit instead of undoing what came in between
    head="${GITHUB_SHA:-$(gh api "repos/${TAP}/commits/${BRANCH}" --jq .sha)}"
    # Such as "Update bindy to 0.8.4, mediatore to 0.6.4"
    headline="Update $(for file in "$@"; do
        [[ "$(grep -m1 -oE "${RELEASE_URL}" "${file}")" =~ ${RELEASE_URL} ]]
        echo "$(basename "${file}" .rb) to ${BASH_REMATCH[2]#v}"
    done | paste -sd, - | sed 's/,/, /g')"
    local additions="[]"
    for file in "$@"; do
        additions="$(jq --arg path "${file}" --arg contents "$(base64 < "${file}" | tr -d '\n')" \
            '. + [{path: $path, contents: $contents}]' <<< "${additions}")"
    done
    # shellcheck disable=SC2016 # the variables are those of GraphQL
    jq -n --arg repo "${TAP}" --arg branch "${BRANCH}" --arg head "${head}" --arg headline "${headline}" \
        --argjson additions "${additions}" '{
            query: "mutation($input: CreateCommitOnBranchInput!) { createCommitOnBranch(input: $input) { commit { url } } }",
            variables: {input: {
                branch: {repositoryNameWithOwner: $repo, branchName: $branch},
                expectedHeadOid: $head,
                message: {headline: $headline},
                fileChanges: {additions: $additions}
            }}
        }' | gh api graphql --input - --jq .data.createCommitOnBranch.commit.url
}

[ "$#" -ge 1 ] || usage
command="$1"
shift
case "${command}" in
    bump) bump "$@" ;;
    check) check "$@" ;;
    commit) commit "$@" ;;
    *) usage ;;
esac
