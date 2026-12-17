class Draw < Formula
  desc "Schema-checked OCI container and VM image builder with SBOM gates and Ed25519 signing"
  homepage "https://17robots.github.io/draw/"
  version "0.13.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.13.9/draw-0.13.9-macos-aarch64.tar.gz"
      sha256 "aa7cc3672bccdd56250debaf088e3ac2021260e9dd5b08b4ea00f06a2ca909e2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/draw/releases/download/v0.13.9/draw-0.13.9-linux-x86_64.tar.gz"
      sha256 "d663689146ae7ae351923b75e9feae63473cd1775e0dd75eedf25e99066c10b9"
    end
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.13.9/draw-0.13.9-linux-aarch64.tar.gz"
      sha256 "5d6c3547c4cbb756e26bcc194272f99fc2fa7caae8dba1c5c46d69c23d2d3e22"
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
