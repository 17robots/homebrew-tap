class Draw < Formula
  desc "Schema-checked OCI container and VM image builder with SBOM gates and Ed25519 signing"
  homepage "https://17robots.github.io/draw/"
  version "0.13.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.13.6/draw-0.13.6-macos-aarch64.tar.gz"
      sha256 "149bba7c36ee2f84e72a04398e457265a01ef9ed420161f750a43be697f4635b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/draw/releases/download/v0.13.6/draw-0.13.6-linux-x86_64.tar.gz"
      sha256 "3385a1c513e6401e64cafc1ca97fbb3b45caa8c2f4c4c6edac1b02755d296c8f"
    end
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.13.6/draw-0.13.6-linux-aarch64.tar.gz"
      sha256 "f4261a60ad830a603849f574965d3e3bbf9efc0c5785a2d6b31856260f1b4ad7"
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
