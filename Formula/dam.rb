class Dam < Formula
  desc "DCF-native Infrastructure as Code engine with built-in cloud and 17robots providers"
  homepage "https://17robots.github.io/dam/"
  version "0.32.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.32.15/dam-0.32.15-macos-aarch64.tar.gz"
      sha256 "506d2611448d4fcfde247126ddc5ef41966f1649fcf739d83c48cee3afa76f90"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dam/releases/download/v0.32.15/dam-0.32.15-linux-x86_64.tar.gz"
      sha256 "f21311119886f83866ae5fe9d175826bfa5631574b322f891f0cdcde902eea2a"
    end
    on_arm do
      url "https://github.com/17robots/dam/releases/download/v0.32.15/dam-0.32.15-linux-aarch64.tar.gz"
      sha256 "a28365b0361c8370572bb3df0878916911ed79ffa04a92baf8f0b7a6c7d16a55"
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
