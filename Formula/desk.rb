class Desk < Formula
  desc "Single-binary container and workload orchestrator driven by typed DCF manifests"
  homepage "https://17robots.github.io/desk/"
  version "0.28.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.10/desk-0.28.10-macos-aarch64.tar.gz"
      sha256 "4ee48bfef5867931c5972d93050dbc64adfa2be1c93492c23a8af543162293eb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/desk/releases/download/v0.28.10/desk-0.28.10-linux-x86_64.tar.gz"
      sha256 "ad2c51bfea10a26dfcc31b6abfc2aaebc5e29e0c36a531110d2c23f2fbe8991e"
    end
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.10/desk-0.28.10-linux-aarch64.tar.gz"
      sha256 "8f936578748455571913d48616ae3c01aa833a4a65211d94252b796311ee59d2"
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
