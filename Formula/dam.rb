class Dam < Formula
  desc "DCF-native Infrastructure as Code engine with built-in cloud and 17robots providers"
  homepage "https://17robots.github.io/dam/"
  version "0.32.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.32.5/dam-0.32.5-macos-aarch64.tar.gz"
      sha256 "8d900a68beb676694e037886ecccb3dd85d2f5298caeadb2c057cea615e2d838"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dam/releases/download/v0.32.5/dam-0.32.5-linux-x86_64.tar.gz"
      sha256 "3bd8431b347f6485560d9414e99a94a460b8f98006685a4a4eab7f54913a87fe"
    end
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.32.5/dam-0.32.5-linux-aarch64.tar.gz"
      sha256 "abcf7936455dded143f3372f18d86e66b029192a62f71005fd0f345954098eda"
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
