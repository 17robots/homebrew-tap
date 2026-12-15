class Draw < Formula
  desc "Schema-checked OCI container and VM image builder with SBOM gates and Ed25519 signing"
  homepage "https://17robots.github.io/draw/"
  version "0.13.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.13.7/draw-0.13.7-macos-aarch64.tar.gz"
      sha256 "b28a58f670aeb553ce9f2178fc5138ab6fe312af0268420fc8f57454b0cd6b37"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/draw/releases/download/v0.13.7/draw-0.13.7-linux-x86_64.tar.gz"
      sha256 "dbd4e6caeb9c7e079f62fbe39517760df0037bbf40510c6a58a351a176b055f7"
    end
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.13.7/draw-0.13.7-linux-aarch64.tar.gz"
      sha256 "c3b67bb1e8aac3b3ea8ab7db8b963e374bf4dbd371941eeacdfae002bd9f0cdb"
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
