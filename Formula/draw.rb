class Draw < Formula
  desc "Schema-checked OCI container and VM image builder with SBOM gates and Ed25519 signing"
  homepage "https://17robots.github.io/draw/"
  version "0.14.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.14.3/draw-0.14.3-macos-aarch64.tar.gz"
      sha256 "60bd59f2b66177e1b6e0d229ea55110b2af841d154a450d2420fee5f33744fb7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/draw/releases/download/v0.14.3/draw-0.14.3-linux-x86_64.tar.gz"
      sha256 "33b47823cea5337639593cbcb1d638e70729df638de52c8984b8b070d572722a"
    end
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.14.3/draw-0.14.3-linux-aarch64.tar.gz"
      sha256 "a204c3ffc217d4879228328e91e0e1a082174ff0b1b6b11a000d26ebf6f6362b"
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
