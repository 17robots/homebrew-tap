class Dam < Formula
  desc "DCF-native Infrastructure as Code engine with built-in cloud and 17robots providers"
  homepage "https://17robots.github.io/dam/"
  version "0.32.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.32.12/dam-0.32.12-macos-aarch64.tar.gz"
      sha256 "4285e64a9337f5916685b66db941117cd818446b579e8ef27ac6d55c28839fbb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dam/releases/download/v0.32.12/dam-0.32.12-linux-x86_64.tar.gz"
      sha256 "757c03d4c0a2a6ae3160d8037fde1fc50a03988edf02e243235e938c5ea6860a"
    end
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.32.12/dam-0.32.12-linux-aarch64.tar.gz"
      sha256 "d054b0bd5dccdb44058507f81ca50fd39f66d4af7b1ad31e63201dd19a0a82d8"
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
