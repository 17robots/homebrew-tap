class Draw < Formula
  desc "Schema-checked OCI container and VM image builder with SBOM gates and Ed25519 signing"
  homepage "https://17robots.github.io/draw/"
  version "0.14.9"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.14.9/draw-0.14.9-macos-aarch64.tar.gz"
      sha256 "7c2f982c1e935daa489190c592aca31773c790a2ba7571a90ede4a024985647e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/draw/releases/download/v0.14.9/draw-0.14.9-linux-x86_64.tar.gz"
      sha256 "84aa649c77820e20f7512395b5809fb9164493d6d1adb22a61542bc51e54c029"
    end
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.14.9/draw-0.14.9-linux-aarch64.tar.gz"
      sha256 "44e63d974ece512bb070dba29a0f69c1c9bf602daf310e45a38df6f46a6b816d"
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
