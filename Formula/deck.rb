class Deck < Formula
  desc "Local task runner and approval-gated infrastructure & recipe pipeline server"
  homepage "https://17robots.github.io/deck/"
  version "0.3.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.6/deck-0.3.6-macos-aarch64.tar.gz"
      sha256 "8881d9e50f40dc290be20ef3e85f5e98ca3b92ef9de0ea56ce6ac177a126fbb0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/deck/releases/download/v0.3.6/deck-0.3.6-linux-x86_64.tar.gz"
      sha256 "cb7b8a334ca76cba3458ab07fe435ef85a2ec1356305553a84983ff11457e553"
    end
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.6/deck-0.3.6-linux-aarch64.tar.gz"
      sha256 "936149c48c1bcb4d51109154801af1a716cd7bc6004838c7b5a187ea8872c65d"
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
