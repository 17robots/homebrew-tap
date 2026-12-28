class Door < Formula
  desc "Zero-trust private access gateway with JIT approvals, outbound connectors, and web app proxy"
  homepage "https://17robots.github.io/door/"
  version "0.8.24"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.24/door-0.8.24-macos-aarch64.tar.gz"
      sha256 "d69bf057c976f0305e59af213878b8a9a96cca792311ece27f5fa21a0d85215d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/door/releases/download/v0.8.24/door-0.8.24-linux-x86_64.tar.gz"
      sha256 "0271cc40f91606a2ed63585310d3101fb3a7f2dee829ec6864ee6b067dfc93b7"
    end
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.24/door-0.8.24-linux-aarch64.tar.gz"
      sha256 "3316db34e28ee8cd39295f207a6376520386408b7b8103e7e70e5384b6ba6c66"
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
