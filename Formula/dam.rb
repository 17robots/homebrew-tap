class Dam < Formula
  desc "DCF-native Infrastructure as Code engine with built-in cloud and 17robots providers"
  homepage "https://17robots.github.io/dam/"
  version "0.32.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.32.6/dam-0.32.6-macos-aarch64.tar.gz"
      sha256 "e32073a233d5904c9e56f8a1f0fa5c44ce8d47df538807f562d2e8a26000090d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dam/releases/download/v0.32.6/dam-0.32.6-linux-x86_64.tar.gz"
      sha256 "363fb9bebbd2a9bf7f687f9da142c0f1574386686c21fc7f9ad0baa4f66028b0"
    end
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.32.6/dam-0.32.6-linux-aarch64.tar.gz"
      sha256 "b0984c71221092aeb5ca68452615b8dfc42f839941aecc9f91389e9a4e0f4164"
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
