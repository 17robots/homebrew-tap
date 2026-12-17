class Deck < Formula
  desc "Local task runner and approval-gated infrastructure & recipe pipeline server"
  homepage "https://17robots.github.io/deck/"
  version "0.3.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.9/deck-0.3.9-macos-aarch64.tar.gz"
      sha256 "496c1ef7347f05f5b56f9a223b4199158d5a617c4a6a29aa2160b4e80e9bbfd8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/deck/releases/download/v0.3.9/deck-0.3.9-linux-x86_64.tar.gz"
      sha256 "0268de54da07486ccc2e2858223b6e739bdb1e125dd01d7729333e79c9431bb6"
    end
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.9/deck-0.3.9-linux-aarch64.tar.gz"
      sha256 "ccbd36795b1d4ff2a2c21cb98d7a3b7cec7cc07023e97458de4e164842d39629"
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
