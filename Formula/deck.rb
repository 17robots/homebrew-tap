class Deck < Formula
  desc "Local task runner and approval-gated infrastructure & recipe pipeline server"
  homepage "https://17robots.github.io/deck/"
  version "0.3.23"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.23/deck-0.3.23-macos-aarch64.tar.gz"
      sha256 "fa0a6fbe00b3f0dab047e26c3785d57e0c13a631cf59923b763881ef2fcfc6c1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/deck/releases/download/v0.3.23/deck-0.3.23-linux-x86_64.tar.gz"
      sha256 "3ceaf661c9b3791b76ba2c04cb7a25cc845184daf46e1eb0a4a30ef0a2e6a90f"
    end
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.23/deck-0.3.23-linux-aarch64.tar.gz"
      sha256 "8b11a3d1f9b503dd3be3de8e5fbd48c539241727d1eae4bac43b050bbf7fd22a"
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
