class Dam < Formula
  desc "DCF-native Infrastructure as Code engine with built-in cloud and 17robots providers"
  homepage "https://17robots.github.io/dam/"
  version "0.33.9"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.33.9/dam-0.33.9-macos-aarch64.tar.gz"
      sha256 "b016dc617e0ff9cd9f23b82afd8df7a9ea4759b854627ac3912837acb067adae"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dam/releases/download/v0.33.9/dam-0.33.9-linux-x86_64.tar.gz"
      sha256 "89724fb4b4f88bb6d0216d4fbff70adcb1a25d36bbbaffbadeb688a49ab31ff6"
    end
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.33.9/dam-0.33.9-linux-aarch64.tar.gz"
      sha256 "385c53c238efb7eb6cd6da85adb17058cc80aca534117e09d4f279359ac3ae5c"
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
