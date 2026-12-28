class Mediatore < Formula
  desc "Run code in a throwaway virtual machine that acts for you without your login"
  homepage "https://firestoned.github.io/mediatore/"
  license "Apache-2.0"

  # Releases have binaries for Apple silicon and 64-bit Intel Linux only
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/firestoned/mediatore/releases/download/v0.6.5/mediatore-0.6.5-darwin-arm64"
      sha256 "4ccc10165f9ed8c9967dde5454989f1ee486f4003546dd7c1884b30807a870bb"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/firestoned/mediatore/releases/download/v0.6.5/mediatore-0.6.5-linux-amd64"
      sha256 "ca4658d5a25f11b19e4b0223ad86045de8197087834d5e6a87c906d3d690d67a"
    end
  end

  def install
    bin.install Dir["mediatore-*"].first => "mediatore"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mediatore --version")
  end
end
