class Deck < Formula
  desc "Local task runner and approval-gated infrastructure & recipe pipeline server"
  homepage "https://17robots.github.io/deck/"
  version "0.3.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.12/deck-0.3.12-macos-aarch64.tar.gz"
      sha256 "39ab6281e7caa2b2cf5807157e9e5029d8e65a1ceddd8f99f54dda84eb1f15e8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/deck/releases/download/v0.3.12/deck-0.3.12-linux-x86_64.tar.gz"
      sha256 "4731f5cff1b740ed84687cbe723bb4669198da4071eb64dc3a644f9a6d59c703"
    end
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.12/deck-0.3.12-linux-aarch64.tar.gz"
      sha256 "c768959053bb144864079128d0b8eae96e54ea6407bb799ff8a58157c9e23952"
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
