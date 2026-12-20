class Draw < Formula
  desc "Schema-checked OCI container and VM image builder with SBOM gates and Ed25519 signing"
  homepage "https://17robots.github.io/draw/"
  version "0.13.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.13.13/draw-0.13.13-macos-aarch64.tar.gz"
      sha256 "215a86560e0afe9a77a207375275b47d0f8ea1fe8ed594e8e1f55d00614469f4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/draw/releases/download/v0.13.13/draw-0.13.13-linux-x86_64.tar.gz"
      sha256 "791ee52c459d8337819ec5875ea3e57ba55403bcf1803ed1377947ef636b3d2a"
    end
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.13.13/draw-0.13.13-linux-aarch64.tar.gz"
      sha256 "8fb0db3650c59c664fbb2de1fb6b5cb6e534ba899af20eee8ae7aa933a8c3893"
    end
  end

  def install
    bin.install Dir["bin/*"]
    generate_completions_from_executable(bin/"draw", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/draw -V")
  end
end
