class Dam < Formula
  desc "DCF-native Infrastructure as Code engine with built-in cloud and 17robots providers"
  homepage "https://17robots.github.io/dam/"
  version "0.32.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.32.13/dam-0.32.13-macos-aarch64.tar.gz"
      sha256 "1dd8c8b9e9ed53e0363198d40d3039de44218eae8f64101b94ccb4e6bb38a398"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dam/releases/download/v0.32.13/dam-0.32.13-linux-x86_64.tar.gz"
      sha256 "78c0b08d3bab49eef1688222ddd1dc6c41aceb1d741f64bcc485d1833903bd71"
    end
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.32.13/dam-0.32.13-linux-aarch64.tar.gz"
      sha256 "f4afc3316ec735ae7b4dcc21ee9037e91c3fdc3f6d7dfb62d1d44a4426a523bc"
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
