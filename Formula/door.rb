class Door < Formula
  desc "Zero-trust private access gateway with JIT approvals, outbound connectors, and web app proxy"
  homepage "https://17robots.github.io/door/"
  version "0.8.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.15/door-0.8.15-macos-aarch64.tar.gz"
      sha256 "6d5f805638359f5717d19b532da6a911e8236f7b948f90a9b5e0afe03f0c3fe0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/door/releases/download/v0.8.15/door-0.8.15-linux-x86_64.tar.gz"
      sha256 "ed739225d5e4cc7328ab0e06cd553ed51e13c8646dee3bb7ea50a6d61ad28065"
    end
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.15/door-0.8.15-linux-aarch64.tar.gz"
      sha256 "b21d690c52fd7f165db56f9da4a6e249cdad96a9ceddfa5e9c9bc6a79f949d1d"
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
