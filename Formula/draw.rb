class Draw < Formula
  desc "Schema-checked OCI container and VM image builder with SBOM gates and Ed25519 signing"
  homepage "https://17robots.github.io/draw/"
  version "0.13.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.13.11/draw-0.13.11-macos-aarch64.tar.gz"
      sha256 "2caf0fc326e09c17191b7ad1dfd25a04d5cf1b9b277616624e785a1014515073"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/draw/releases/download/v0.13.11/draw-0.13.11-linux-x86_64.tar.gz"
      sha256 "ee2b9baae850c36a2a2cb92dbf6f62c690618db16f30c3f430fd5086179d982b"
    end
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.13.11/draw-0.13.11-linux-aarch64.tar.gz"
      sha256 "d06cc54de21470188139363326a9e810a016b354a8bbffb01e78356f40deb9d9"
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
