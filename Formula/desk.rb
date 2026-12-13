class Desk < Formula
  desc "Single-binary container and workload orchestrator driven by typed DCF manifests"
  homepage "https://17robots.github.io/desk/"
  version "0.28.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.4/desk-0.28.4-macos-aarch64.tar.gz"
      sha256 "e35c1399b1f4f8dc4e6e7edd7444e7af72d82e2b5768013b9a932b1286a3f842"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/desk/releases/download/v0.28.4/desk-0.28.4-linux-x86_64.tar.gz"
      sha256 "79dbbf306126f1f4d7bc73e29aaefb364609037f636cbe6f0ff4f7721625fedb"
    end
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.4/desk-0.28.4-linux-aarch64.tar.gz"
      sha256 "9f482b6fb94efa904f01693b0dbe93975f4f0e1399a34302ad88f305948e2f6e"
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
