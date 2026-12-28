class Door < Formula
  desc "Zero-trust private access gateway with JIT approvals, outbound connectors, and web app proxy"
  homepage "https://17robots.github.io/door/"
  version "0.8.23"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.23/door-0.8.23-macos-aarch64.tar.gz"
      sha256 "7aac4f649a45f91b53f0f5492af5841812402ffe61dd31b8b25feb8060f33899"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/door/releases/download/v0.8.23/door-0.8.23-linux-x86_64.tar.gz"
      sha256 "b08554138ab0b20b386b1bb90d88fe019e4a88902627dea258110695a0725405"
    end
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.23/door-0.8.23-linux-aarch64.tar.gz"
      sha256 "3e0d9650dd85e7dcbccc1740e2b5617d67c65e8b582ec2bc382a887e1b362b3b"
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
