class Mediatore < Formula
  desc "Run code in a throwaway virtual machine that acts for you without your login"
  homepage "https://firestoned.github.io/mediatore/"
  license "Apache-2.0"

  # Releases have binaries for Apple silicon and 64-bit Intel Linux only
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/firestoned/mediatore/releases/download/v0.6.3/mediatore-0.6.3-darwin-arm64"
      sha256 "7da0d0e21cb35ac99d0ecad60251809aee8548e4aab9a7a1f4ab5fdde39fe604"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/firestoned/mediatore/releases/download/v0.6.3/mediatore-0.6.3-linux-amd64"
      sha256 "f52c24237c8ef8ce19f89a387e8d55d75c31c57cd7893981254d3e400a6f5585"
    end
  end

  def install
    bin.install Dir["mediatore-*"].first => "mediatore"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mediatore --version")
  end
end
