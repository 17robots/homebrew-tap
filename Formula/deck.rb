class Deck < Formula
  desc "Local task runner and approval-gated infrastructure & recipe pipeline server"
  homepage "https://17robots.github.io/deck/"
  version "0.3.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.14/deck-0.3.14-macos-aarch64.tar.gz"
      sha256 "0cac2df3a9a8877ef0a6e7e7c80d6d8ab44830c18b9ceda49d9a328b47d4b6fa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/deck/releases/download/v0.3.14/deck-0.3.14-linux-x86_64.tar.gz"
      sha256 "86dfb1b20683d679646fa96b790d66eee8ce7b066cff91b32d61ca007bb93925"
    end
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.14/deck-0.3.14-linux-aarch64.tar.gz"
      sha256 "aa6048a8dbfce589aa160551fb5302c27f250e9e6d0c108d14d3fdc3c2a4b415"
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
