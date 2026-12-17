class Desk < Formula
  desc "Single-binary container and workload orchestrator driven by typed DCF manifests"
  homepage "https://17robots.github.io/desk/"
  version "0.28.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.9/desk-0.28.9-macos-aarch64.tar.gz"
      sha256 "c92aa52964884ce6f008203c8124290d76908c447e4282ee7e09fb0a097ae021"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/desk/releases/download/v0.28.9/desk-0.28.9-linux-x86_64.tar.gz"
      sha256 "c213122927cf9993c3add621962963a118abcdcda5442b28c5c54b10e0b48202"
    end
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.9/desk-0.28.9-linux-aarch64.tar.gz"
      sha256 "6b10546cd2b556c3afc65d5e91a0b35d38ff65e08781bbd9d0272d058a983611"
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
