class Deck < Formula
  desc "Local task runner and approval-gated infrastructure & recipe pipeline server"
  homepage "https://17robots.github.io/deck/"
  version "0.3.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.10/deck-0.3.10-macos-aarch64.tar.gz"
      sha256 "6936294445d12d733f5885d5eec6b7aaaaa1fd5a4daecf53ccb39fc597cc9d16"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/deck/releases/download/v0.3.10/deck-0.3.10-linux-x86_64.tar.gz"
      sha256 "7b006121989c2ec92f7a23ce396eaf8db1d25fdbaabe0858b7bc333227af7b96"
    end
    on_arm do
      url "https://github.com/17robots/deck/releases/download/v0.3.10/deck-0.3.10-linux-aarch64.tar.gz"
      sha256 "fc6e5d9ce2324e4d55c62fb84d7238d8943bc791eac6e8b62ae28aef967d23ae"
    end
  end

  def install
    bin.install Dir["bin/*"]
    generate_completions_from_executable(bin/"deck", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/deck -V")
  end
end
