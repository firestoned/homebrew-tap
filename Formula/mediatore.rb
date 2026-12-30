class Mediatore < Formula
  desc "Run code in a throwaway virtual machine that acts for you without your login"
  homepage "https://firestoned.github.io/mediatore/"
  license "Apache-2.0"

  # Releases have binaries for Apple silicon and 64-bit Intel Linux only
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/firestoned/mediatore/releases/download/v0.6.6/mediatore-0.6.6-darwin-arm64"
      sha256 "e6aed801f59a19aedadd3d0df2d10b2d69930042cfc49b016dbe1bd849d991ec"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/firestoned/mediatore/releases/download/v0.6.6/mediatore-0.6.6-linux-amd64"
      sha256 "36d5f00f7462c0844c9f20bd08ee352d9c704a208570c8801c312f45b3b0ef2f"
    end
  end

  def install
    bin.install Dir["mediatore-*"].first => "mediatore"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mediatore --version")
  end
end
