class Door < Formula
  desc "Zero-trust private access gateway with JIT approvals, outbound connectors, and web app proxy"
  homepage "https://17robots.github.io/door/"
  version "0.8.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.13/door-0.8.13-macos-aarch64.tar.gz"
      sha256 "f128bff37a33ec4ca56d104aa5bdae7d00a4b6fcc6299ea0e95c0b432bacf661"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/door/releases/download/v0.8.13/door-0.8.13-linux-x86_64.tar.gz"
      sha256 "fcaa27c5fbff02dfba394c9a03af5fd1136f14305961f71d1c73bac5e1457871"
    end
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.13/door-0.8.13-linux-aarch64.tar.gz"
      sha256 "897e2e87a2256a469147d4ef90c175eb5ad67efb13f41a2640716b3e147a9471"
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
