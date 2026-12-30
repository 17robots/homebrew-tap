class Deck < Formula
  desc "Local task runner and approval-gated infrastructure & recipe pipeline server"
  homepage "https://17robots.github.io/deck/"
  version "0.3.25"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.25/deck-0.3.25-macos-aarch64.tar.gz"
      sha256 "36f6fc5cae2df13f45a8db6960680aa42335ba5618a176a995833f7630b1512c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/deck/releases/download/v0.3.25/deck-0.3.25-linux-x86_64.tar.gz"
      sha256 "32eb596ed6b8ea38ff11c8f51539d165c33ad46f830880c6fffe6d4ce0df7c8c"
    end
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.25/deck-0.3.25-linux-aarch64.tar.gz"
      sha256 "d4d6c49dbef1990dcb2e6b2df973cd113452bb8b223718a19edf6d79cf22c6be"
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
