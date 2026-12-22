class Deck < Formula
  desc "Local task runner and approval-gated infrastructure & recipe pipeline server"
  homepage "https://17robots.github.io/deck/"
  version "0.3.18"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.18/deck-0.3.18-macos-aarch64.tar.gz"
      sha256 "3cefb3f8e851b335e6eff69e68ec9e2babde30be310b1ca81f2a1efa357a459b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/deck/releases/download/v0.3.18/deck-0.3.18-linux-x86_64.tar.gz"
      sha256 "b8216f46cdafab24803610fe9f5233412c877ff90783cef37befd5aba9b18e7d"
    end
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.18/deck-0.3.18-linux-aarch64.tar.gz"
      sha256 "ece52bfc2cc67371f6b47b70e843a5e7a8603a6f0b33631198d7222815d4dbed"
    end
  end

  def install
    bin.install Dir["bin/*"]
    generate_completions_from_executable(bin/"deck", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/deck -V")
  end
end
