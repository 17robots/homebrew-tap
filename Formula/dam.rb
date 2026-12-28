class Dam < Formula
  desc "DCF-native Infrastructure as Code engine with built-in cloud and 17robots providers"
  homepage "https://17robots.github.io/dam/"
  version "0.33.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.33.7/dam-0.33.7-macos-aarch64.tar.gz"
      sha256 "393b65056603db900c66e6ab7b7512e71ff5aeb85e2223e073852bcc935034a5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dam/releases/download/v0.33.7/dam-0.33.7-linux-x86_64.tar.gz"
      sha256 "9a77b4226fea9feed88e070ac715bbb806f43c742460869b034a9171258ab111"
    end
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.33.7/dam-0.33.7-linux-aarch64.tar.gz"
      sha256 "0e398134e8cb1fef396f34645ac43417911ac7be135d129af633c00f21e04678"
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
