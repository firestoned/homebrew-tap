class Bindy < Formula
  desc "BIND9 DNS operator for Kubernetes"
  homepage "https://firestoned.github.io/bindy/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firestoned/bindy/releases/download/v0.8.3/bindy-macos-arm64.tar.gz"
      sha256 "252174a7d7b3c9a9f9330760f32f0c6a92d646403fb5c098680d516e16e4ba4b"
    end
    on_intel do
      url "https://github.com/firestoned/bindy/releases/download/v0.8.3/bindy-macos-amd64.tar.gz"
      sha256 "5a97186c3b115359b8b84ab2367124cab14bfff007a99690d876a5824d079d45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/firestoned/bindy/releases/download/v0.8.3/bindy-linux-arm64.tar.gz"
      sha256 "9d9e101aa147e7d9b60979a07cf1dd41ea8b7e93eeb7c145a496437fd3f68b1e"
    end
    on_intel do
      url "https://github.com/firestoned/bindy/releases/download/v0.8.3/bindy-linux-amd64.tar.gz"
      sha256 "5c88a37ea3d60f674c477cfa0bc30bde8801194c12205d4b756b747e23748665"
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
