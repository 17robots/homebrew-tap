class Door < Formula
  desc "Zero-trust private access gateway with JIT approvals, outbound connectors, and web app proxy"
  homepage "https://17robots.github.io/door/"
  version "0.8.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.12/door-0.8.12-macos-aarch64.tar.gz"
      sha256 "162f045c43e34d70b25a1bd56709d4e4d8b65552a00281adc5a0a1815a5cb293"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/door/releases/download/v0.8.12/door-0.8.12-linux-x86_64.tar.gz"
      sha256 "b7482bab8b0cf698901bb4fdaa69ea931cffc1bf610965ced29ffbfac857e08e"
    end
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.12/door-0.8.12-linux-aarch64.tar.gz"
      sha256 "3175e17c728e251b9914b16fc6d602c2636ed6f68b4c417c4c1b7c645710b4c3"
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
