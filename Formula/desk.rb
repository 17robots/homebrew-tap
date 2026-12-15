class Desk < Formula
  desc "Single-binary container and workload orchestrator driven by typed DCF manifests"
  homepage "https://17robots.github.io/desk/"
  version "0.28.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.5/desk-0.28.5-macos-aarch64.tar.gz"
      sha256 "76b0f954f2b4553e8f8c6fc0b572992d550d1b984d502c9a6654b21c95991a8a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/desk/releases/download/v0.28.5/desk-0.28.5-linux-x86_64.tar.gz"
      sha256 "8f0afee102c9b6d91015b842bdbc7ee29acf9ace16eef807b4e041d9556e499b"
    end
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.5/desk-0.28.5-linux-aarch64.tar.gz"
      sha256 "2036e3cba83bb592e8b99f9da719f7c12954a1328529266c50c0c331d36c3bce"
    end
  end

  def install
    bin.install Dir["bin/*"]
    generate_completions_from_executable(bin/"desk", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/desk -V")
  end
end
