class Bindy < Formula
  desc "BIND9 DNS operator for Kubernetes"
  homepage "https://firestoned.github.io/bindy/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/firestoned/bindy/releases/download/v0.9.1/bindy-macos-arm64.tar.gz"
      sha256 "a65754c5661ef55d035d47bdb2601e24b054497eebe2b41f3c03526316e15f6b"
    end
    on_intel do
      url "https://github.com/firestoned/bindy/releases/download/v0.9.1/bindy-macos-amd64.tar.gz"
      sha256 "b603a4cf0dabaa4d750a1b4836a70ec756048493b28d9db2ea67b8aa4f51f3d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/firestoned/bindy/releases/download/v0.9.1/bindy-linux-arm64.tar.gz"
      sha256 "0cbc9213d102e5181ee20fa4d034c461b40defed52086f654b0bcd9088791842"
    end
    on_intel do
      url "https://github.com/firestoned/bindy/releases/download/v0.9.1/bindy-linux-amd64.tar.gz"
      sha256 "d75d90a5ac348ca29c04f393c6619eb00e348ed0f0b214aa42ee78030e2630a3"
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
