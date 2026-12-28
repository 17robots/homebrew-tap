class Desk < Formula
  desc "Single-binary container and workload orchestrator driven by typed DCF manifests"
  homepage "https://17robots.github.io/desk/"
  version "0.28.24"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.24/desk-0.28.24-macos-aarch64.tar.gz"
      sha256 "bb8faba64f2b53deead03e63670931f5ff9d308620cdd678c0461d4662f32780"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/desk/releases/download/v0.28.24/desk-0.28.24-linux-x86_64.tar.gz"
      sha256 "45c8e92badd9b61c52fe5f860b8bfc328b49080716fdd4dfb9d1e606d23a340d"
    end
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.24/desk-0.28.24-linux-aarch64.tar.gz"
      sha256 "9660eba4c48374ea3be92981a039f46dcbfd6a4e4911ac6bb65882ca28808003"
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
