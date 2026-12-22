class Door < Formula
  desc "Zero-trust private access gateway with JIT approvals, outbound connectors, and web app proxy"
  homepage "https://17robots.github.io/door/"
  version "0.8.18"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.18/door-0.8.18-macos-aarch64.tar.gz"
      sha256 "d535ffbb474c1a714b572380871ce3e72a18231368cec3fb887b6270ec9184be"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/door/releases/download/v0.8.18/door-0.8.18-linux-x86_64.tar.gz"
      sha256 "d06823aa5ed9e5e57dacaa8ea028b9a5692da57d679ca5d33bb9ef65f810d8b3"
    end
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.18/door-0.8.18-linux-aarch64.tar.gz"
      sha256 "50aae07d0d108e3095110dc2a1551573c5c898b3d03f4f3dbde505ac568bbb85"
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
