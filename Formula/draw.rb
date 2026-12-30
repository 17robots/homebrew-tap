class Draw < Formula
  desc "Schema-checked OCI container and VM image builder with SBOM gates and Ed25519 signing"
  homepage "https://17robots.github.io/draw/"
  version "0.14.10"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.14.10/draw-0.14.10-macos-aarch64.tar.gz"
      sha256 "74f9524c64282fb275c06a326cef0c334ee71c1ed03d7a81e93cc9c66b5ceec2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/draw/releases/download/v0.14.10/draw-0.14.10-linux-x86_64.tar.gz"
      sha256 "53cef256992fc47719a67d8481a8fa149707f63e4f9209a2532cd62828339149"
    end
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.14.10/draw-0.14.10-linux-aarch64.tar.gz"
      sha256 "fc0dd053aa3fe1fcd4c6bd0845aa1e8896e1ec5b1cf57a7051409a8b7a117abf"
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
