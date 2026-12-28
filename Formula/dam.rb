class Dam < Formula
  desc "DCF-native Infrastructure as Code engine with built-in cloud and 17robots providers"
  homepage "https://17robots.github.io/dam/"
  version "0.33.8"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.33.8/dam-0.33.8-macos-aarch64.tar.gz"
      sha256 "93f79976b22478c141d060991a621ff6741bb03d14aaadcb456602dc77a4001b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dam/releases/download/v0.33.8/dam-0.33.8-linux-x86_64.tar.gz"
      sha256 "be79a02177c45a38a8ab2cdce8db976de24dc0683befe911af18d38184edd246"
    end
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.33.8/dam-0.33.8-linux-aarch64.tar.gz"
      sha256 "443228d97865e3c014ce6c1b4890572caab7e628dd6968253455b2bfdf880bc6"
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
