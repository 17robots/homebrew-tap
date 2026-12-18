class Dam < Formula
  desc "DCF-native Infrastructure as Code engine with built-in cloud and 17robots providers"
  homepage "https://17robots.github.io/dam/"
  version "0.32.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.32.11/dam-0.32.11-macos-aarch64.tar.gz"
      sha256 "52369378d0fc8ed13412d45e2f6540ed3538b9141c6891e28309b08b7beb7063"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dam/releases/download/v0.32.11/dam-0.32.11-linux-x86_64.tar.gz"
      sha256 "c09950c506eed365dd99182a13d265a1d1acd1b19751899c2d057c1cc446201c"
    end
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.32.11/dam-0.32.11-linux-aarch64.tar.gz"
      sha256 "b757c9b4dd6ed2dc2eb5a762de5316477f978a169cc650a324002c3fe958153e"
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
