class Dam < Formula
  desc "DCF-native Infrastructure as Code engine with built-in cloud and 17robots providers"
  homepage "https://17robots.github.io/dam/"
  version "0.32.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.32.9/dam-0.32.9-macos-aarch64.tar.gz"
      sha256 "ae4f753e527d999887c261c8a47640ac5ea066a32f93c2f59970f559db9a6a0e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dam/releases/download/v0.32.9/dam-0.32.9-linux-x86_64.tar.gz"
      sha256 "d8a2c21b82a157375d0eea7956f5b1b982d893e5559c40aa0b9ffdc12cf5a34e"
    end
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.32.9/dam-0.32.9-linux-aarch64.tar.gz"
      sha256 "7ef288a4581042e03d31e3c2fffbdad483c83c5f1d5cf590971eab6626dea9bf"
    end
  end

  def install
    bin.install Dir["bin/*"]
    generate_completions_from_executable(bin/"dam", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dam -V")
  end
end
