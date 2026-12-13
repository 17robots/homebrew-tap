class Door < Formula
  desc "Zero-trust private access gateway with JIT approvals, outbound connectors, and web app proxy"
  homepage "https://17robots.github.io/door/"
  version "0.8.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.6/door-0.8.6-macos-aarch64.tar.gz"
      sha256 "66417fc7dfeae603d86553dcd9c92bf1ad09df2f9e8c451b6cfd55c4ce486be2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/door/releases/download/v0.8.6/door-0.8.6-linux-x86_64.tar.gz"
      sha256 "5853b1845a7408872e0ebb5b89c554ca6b478072677261b9ee6ba00f46293e0b"
    end
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.6/door-0.8.6-linux-aarch64.tar.gz"
      sha256 "5f8ff22eaf0e8d8b155d34d2780cefca66db993cd84332fd3a6353f268b1f262"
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
