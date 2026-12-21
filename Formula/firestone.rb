class Firestone < Formula
  desc "Generate API specifications, clients and servers from resource schemas"
  homepage "https://firestoned.github.io/firestone/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firestoned/firestone/releases/download/v0.12.0/firestone-macos-arm64.tar.gz"
      sha256 "6f1bfabba57559a9944057ece04b01ecd9a39147509a75c1c9125442c5e1dd98"
    end
    on_intel do
      url "https://github.com/firestoned/firestone/releases/download/v0.12.0/firestone-macos-amd64.tar.gz"
      sha256 "e2e6ab259ff77d79d9235c8a526b9876d28035417a2c8d296b111544305b1fb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/firestoned/firestone/releases/download/v0.12.0/firestone-linux-arm64.tar.gz"
      sha256 "98cbdfdf1641f41d0b904228a5cd4e5cc4d2be2f2d420b2c895355d4a2155a9e"
    end
    on_intel do
      url "https://github.com/firestoned/firestone/releases/download/v0.12.0/firestone-linux-amd64.tar.gz"
      sha256 "811d8b33f2f43b43269dc390c2162bb036cf406aa08ac836eb94107b3a0ce576"
    end
  end

  def install
    bin.install "firestone"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/firestone --version")
  end
end
