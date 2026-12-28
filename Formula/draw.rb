class Draw < Formula
  desc "Schema-checked OCI container and VM image builder with SBOM gates and Ed25519 signing"
  homepage "https://17robots.github.io/draw/"
  version "0.14.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.14.8/draw-0.14.8-macos-aarch64.tar.gz"
      sha256 "4673b43f5468eece79d9df5bdce5fc42ad8be21016c8bf3a1ca4269e88ede5be"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/draw/releases/download/v0.14.8/draw-0.14.8-linux-x86_64.tar.gz"
      sha256 "57318f2f54e8a34f5ff1fede779a4237e5e8e11d1e1004f40e7d8717e127bb26"
    end
    on_arm do
      url "https://github.com/17robots/draw/releases/download/v0.14.8/draw-0.14.8-linux-aarch64.tar.gz"
      sha256 "7f3be13884b09e6b67a8e927421cf5f937fd83d0ca0e648c53c52e2b50012ea5"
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
