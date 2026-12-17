class Dam < Formula
  desc "DCF-native Infrastructure as Code engine with built-in cloud and 17robots providers"
  homepage "https://17robots.github.io/dam/"
  version "0.32.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.32.10/dam-0.32.10-macos-aarch64.tar.gz"
      sha256 "eb7fa6a1ea696e317bb9cbb2550e36a17f1e982bfc42633348fe6cc475b707ed"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dam/releases/download/v0.32.10/dam-0.32.10-linux-x86_64.tar.gz"
      sha256 "2f7245545dac2d9872f3b2bb56cf04e5f92d54c27fe536e424228c3b97721494"
    end
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.32.10/dam-0.32.10-linux-aarch64.tar.gz"
      sha256 "c8eb47960b53a1170f9e942e9d0fc3c7a04f2f7127cf7705461c042fb0f0f7ae"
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
