class Deck < Formula
  desc "Local task runner and approval-gated infrastructure & recipe pipeline server"
  homepage "https://17robots.github.io/deck/"
  version "0.3.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.11/deck-0.3.11-macos-aarch64.tar.gz"
      sha256 "391ee22bcaf06e49aa1e6886ec77f046cb3c06d5a21d30356b6d0f610e81b9b7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/deck/releases/download/v0.3.11/deck-0.3.11-linux-x86_64.tar.gz"
      sha256 "8d41ded504128847bc10d353942a6e75bcb69c22c292bb66ad0b3a9b7a145583"
    end
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.11/deck-0.3.11-linux-aarch64.tar.gz"
      sha256 "d7814ca73c6fd07ae1cf78b68a5fe5cd80508b676a0fcb9fbcc6a4990a58ef06"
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
