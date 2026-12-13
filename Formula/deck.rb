class Deck < Formula
  desc "Local task runner and approval-gated infrastructure & recipe pipeline server"
  homepage "https://17robots.github.io/deck/"
  version "0.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.4/deck-0.3.4-macos-aarch64.tar.gz"
      sha256 "9ad7c35af8755f27e974dbf8b87b5123907b08d019c2162053fa05ddacca1247"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/deck/releases/download/v0.3.4/deck-0.3.4-linux-x86_64.tar.gz"
      sha256 "1c29bd1586ea7df87d5cc4e6ccd66a04a535601792015d00e22fcfc7cdb38230"
    end
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.4/deck-0.3.4-linux-aarch64.tar.gz"
      sha256 "fb86bacdad42727a753ee4c1159a01c53236b99c4b9c49e9594f05ebd6a06ba5"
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
