class Desk < Formula
  desc "Single-binary container and workload orchestrator driven by typed DCF manifests"
  homepage "https://17robots.github.io/desk/"
  version "0.28.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.3/desk-0.28.3-macos-aarch64.tar.gz"
      sha256 "ff9784aa2629a50bcdd79ca5fc64a30f862cd563a3ff7dac7ab674305a747812"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/desk/releases/download/v0.28.3/desk-0.28.3-linux-x86_64.tar.gz"
      sha256 "ab3aab751b0095fa0a3c9c1163946c214f96c6c0c09eda165e27d7787882b5ce"
    end
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.3/desk-0.28.3-linux-aarch64.tar.gz"
      sha256 "bdbf672c4755d35281a489b12935f9de790d1eb3dc4f539397926da911a168c6"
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
