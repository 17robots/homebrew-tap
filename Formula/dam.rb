class Dam < Formula
  desc "DCF-native Infrastructure as Code engine with built-in cloud and 17robots providers"
  homepage "https://17robots.github.io/dam/"
  version "0.33.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.33.3/dam-0.33.3-macos-aarch64.tar.gz"
      sha256 "c8e51d3a8f4b3a8e50111bc794cb78072faf7a72fd9116ddc86ba087af0d8a84"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dam/releases/download/v0.33.3/dam-0.33.3-linux-x86_64.tar.gz"
      sha256 "58db62f9c4657e4d3ddc3b6c274dd4b08c55a942b748d987bb53b136dd5f16be"
    end
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.33.3/dam-0.33.3-linux-aarch64.tar.gz"
      sha256 "0e6af37f805547a25f50ea38dc47d1af2cbb0cdd91ed1cd16006ee29143fd98c"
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
