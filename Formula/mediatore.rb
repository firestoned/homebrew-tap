class Mediatore < Formula
  desc "Run code in a throwaway virtual machine that acts for you without your login"
  homepage "https://firestoned.github.io/mediatore/"
  license "Apache-2.0"

  # Releases have binaries for Apple silicon and 64-bit Intel Linux only
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/firestoned/mediatore/releases/download/v0.6.4/mediatore-0.6.4-darwin-arm64"
      sha256 "3256e0ddd923c3421c43ffef46da3d598f205a2ccc2381123f4316a38b32c1c2"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/firestoned/mediatore/releases/download/v0.6.4/mediatore-0.6.4-linux-amd64"
      sha256 "db30080e6692d20e87bf0c442cfc6706512124171dd1328b7eaf6947d3e2acaf"
    end
  end

  def install
    bin.install Dir["mediatore-*"].first => "mediatore"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mediatore --version")
  end
end
