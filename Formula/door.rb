class Door < Formula
  desc "Zero-trust private access gateway with JIT approvals, outbound connectors, and web app proxy"
  homepage "https://17robots.github.io/door/"
  version "0.8.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.8/door-0.8.8-macos-aarch64.tar.gz"
      sha256 "b7699578ace01d08f1785ac8f6394dd287ef7eec5bfce4af88418261eaa5a1fa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/door/releases/download/v0.8.8/door-0.8.8-linux-x86_64.tar.gz"
      sha256 "06b4f8c0bc345c2d481aa4622c87f9285c83794a21fb56eebe15d2e08f019f75"
    end
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.8/door-0.8.8-linux-aarch64.tar.gz"
      sha256 "b42af192a96a295736df55238563df246d6ef801197ea68a0bdb6fc2b1c87ba0"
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
