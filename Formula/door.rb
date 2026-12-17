class Door < Formula
  desc "Zero-trust private access gateway with JIT approvals, outbound connectors, and web app proxy"
  homepage "https://17robots.github.io/door/"
  version "0.8.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.11/door-0.8.11-macos-aarch64.tar.gz"
      sha256 "2aac6c5e4709d81b34b84a978451f019bb0cc61ac7eca41d1680ea8ed382812e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/door/releases/download/v0.8.11/door-0.8.11-linux-x86_64.tar.gz"
      sha256 "c73acf049000e640796e646fdb36156c2d4ef89169703b4ff2d5923993b94a4a"
    end
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.11/door-0.8.11-linux-aarch64.tar.gz"
      sha256 "578cdc20b9bab0629e723180a9dfe524b7fe27ebbba965ba3bbc342425abb5ce"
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
