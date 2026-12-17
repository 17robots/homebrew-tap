class Dial < Formula
  desc "Shamir-sealed secrets manager, Vault Transit-compatible KMS, PKI CA, and TOTP vault"
  homepage "https://17robots.github.io/dial/"
  version "0.4.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.13/dial-0.4.13-macos-aarch64.tar.gz"
      sha256 "f6339833799eb5906520f357e243f0f421a1692b2fbfc216530305bddf072d36"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dial/releases/download/v0.4.13/dial-0.4.13-linux-x86_64.tar.gz"
      sha256 "ea7939a3b21eaa3070cfc37c8136b91942e79f31edf6cb7dd5bdb798fa8d8eaf"
    end
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.13/dial-0.4.13-linux-aarch64.tar.gz"
      sha256 "44efa0d029724bb825f50174c274d848e1e4a2c7c22077d26d3b043bfbe567b3"
    end
  end

  def install
    bin.install Dir["bin/*"]
    generate_completions_from_executable(bin/"dial", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dial -V")
  end
end
