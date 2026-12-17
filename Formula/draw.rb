class Draw < Formula
  desc "Schema-checked OCI container and VM image builder with SBOM gates and Ed25519 signing"
  homepage "https://17robots.github.io/draw/"
  version "0.13.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.13.10/draw-0.13.10-macos-aarch64.tar.gz"
      sha256 "7fa217d9dab3b5f14127aed05de64058a0c514268fb7056f749e6384047ec5e6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/draw/releases/download/v0.13.10/draw-0.13.10-linux-x86_64.tar.gz"
      sha256 "d298115b8f6ca03a146dd07d9796a392d0a55d3907abd4f975f0906e60a07669"
    end
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.13.10/draw-0.13.10-linux-aarch64.tar.gz"
      sha256 "ba00b351dc0b8dd92adc667f877804b83b771d79bce9d174005c58765e8c9ebe"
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
