class Deck < Formula
  desc "Local task runner and approval-gated infrastructure & recipe pipeline server"
  homepage "https://17robots.github.io/deck/"
  version "0.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.5/deck-0.3.5-macos-aarch64.tar.gz"
      sha256 "7121c1e1488ffc6e1d1a8feb83f103dd66bd6253a502c3cf9cd09e23e50ca124"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/deck/releases/download/v0.3.5/deck-0.3.5-linux-x86_64.tar.gz"
      sha256 "6f6bd127d87f8f165dfbf3d218bfa4e8cc9366cda825f62f60a6fffe524dcbc7"
    end
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.5/deck-0.3.5-linux-aarch64.tar.gz"
      sha256 "6ff0ca7853ac32e681b75820bb531638fb49848d5f1a43a4c1de5a442d9e5ca5"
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
