class Desk < Formula
  desc "Single-binary container and workload orchestrator driven by typed DCF manifests"
  homepage "https://17robots.github.io/desk/"
  version "0.28.18"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.18/desk-0.28.18-macos-aarch64.tar.gz"
      sha256 "1cd6387cad3d85a01bfa9537ba10c16deb95e60cd32fe551c7f8bcda7cb54ff0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/desk/releases/download/v0.28.18/desk-0.28.18-linux-x86_64.tar.gz"
      sha256 "5964c9c04ccd0cd9beaf3e52a3b7576457d3bdc3aae03a6b01319d3d454228f3"
    end
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.18/desk-0.28.18-linux-aarch64.tar.gz"
      sha256 "4cda63f5556b54fa0209df771289af73e6037f9565d3156dbcd042ec98a579d8"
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
