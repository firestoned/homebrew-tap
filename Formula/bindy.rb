class Bindy < Formula
  desc "BIND9 DNS operator for Kubernetes"
  homepage "https://firestoned.github.io/bindy/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firestoned/bindy/releases/download/v0.9.0/bindy-macos-arm64.tar.gz"
      sha256 "8ae4cf8b28124c061c89e04952d22547f8b448f469c7358a7728571112cb9176"
    end
    on_intel do
      url "https://github.com/firestoned/bindy/releases/download/v0.9.0/bindy-macos-amd64.tar.gz"
      sha256 "fc6216a8a07cbd6a67d2944afe8b47dc5f9482e6d3ffa760ac34ef18294a4bbb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/firestoned/bindy/releases/download/v0.9.0/bindy-linux-arm64.tar.gz"
      sha256 "eeb6d943cf9932b7b6d329e44b96cdcebb5b4f55af7c0b51f92c6c816acefb83"
    end
    on_intel do
      url "https://github.com/firestoned/bindy/releases/download/v0.9.0/bindy-linux-amd64.tar.gz"
      sha256 "2d2785e5e63ba3680a2e1e2e136d10354724af70c8e9baca530ef775d3b84a5e"
    end
  end

  def install
    bin.install "bindy"
    generate_completions_from_executable(bin/"bindy", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bindy --version")
  end
end
