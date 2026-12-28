class Deck < Formula
  desc "Local task runner and approval-gated infrastructure & recipe pipeline server"
  homepage "https://17robots.github.io/deck/"
  version "0.3.24"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.24/deck-0.3.24-macos-aarch64.tar.gz"
      sha256 "4ad879158e6af8b496771c813bd397af6406aa1d063d2d091206d811541525fe"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/deck/releases/download/v0.3.24/deck-0.3.24-linux-x86_64.tar.gz"
      sha256 "7ac48d047a825a1ddd889742d0060336e6ae147bb58cda0922a0e88c3068ea5e"
    end
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.24/deck-0.3.24-linux-aarch64.tar.gz"
      sha256 "b54c1b42751a293fb23c3f150200c44ff0ea8a9d578053bd64926c5baaee7b64"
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
