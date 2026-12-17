class Door < Formula
  desc "Zero-trust private access gateway with JIT approvals, outbound connectors, and web app proxy"
  homepage "https://17robots.github.io/door/"
  version "0.8.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.10/door-0.8.10-macos-aarch64.tar.gz"
      sha256 "2a873270bd0602afb45bcb7d220dbfc5e1be035b95993811095e91e8c7db4ed4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/door/releases/download/v0.8.10/door-0.8.10-linux-x86_64.tar.gz"
      sha256 "c7b2a9660a7563eb251d9845a1af4187d4b2ab312b551fc35e7139b4be854bea"
    end
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.10/door-0.8.10-linux-aarch64.tar.gz"
      sha256 "0ff674f240b10345a8f81af7fc55e1ce74af31e45dd54149d75ffd66d421e4b0"
    end
  end

  def install
    bin.install Dir["bin/*"]
    generate_completions_from_executable(bin/"door", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/door -V")
  end
end
