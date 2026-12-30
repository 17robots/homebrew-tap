class Desk < Formula
  desc "Single-binary container and workload orchestrator driven by typed DCF manifests"
  homepage "https://17robots.github.io/desk/"
  version "0.28.26"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.26/desk-0.28.26-macos-aarch64.tar.gz"
      sha256 "44342deccb6847ac2f2455983f2ad204ee79ff8449b0c608cf4a3f1bc15699e2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/desk/releases/download/v0.28.26/desk-0.28.26-linux-x86_64.tar.gz"
      sha256 "fded72b59656eca5506cc5efcda8c2f512e57a1db42389f078f73c1523969485"
    end
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.26/desk-0.28.26-linux-aarch64.tar.gz"
      sha256 "a3af114c5de6b34fa00c5e1d33c300feaa5de2e8b00f4baa9a6cdf7d28c6011b"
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
