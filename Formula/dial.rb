class Dial < Formula
  desc "Shamir-sealed secrets manager, Vault Transit-compatible KMS, PKI CA, and TOTP vault"
  homepage "https://17robots.github.io/dial/"
  version "0.4.28"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.28/dial-0.4.28-macos-aarch64.tar.gz"
      sha256 "226ffcaea24ba27cee396bb8d674f6f43ccfb540c6e8e100846e48d0107e3116"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dial/releases/download/v0.4.28/dial-0.4.28-linux-x86_64.tar.gz"
      sha256 "7cd4a00c8e03c18a6c9f0a21f0b21ac4ec120da60923d4fc6bfd3611b92f7b43"
    end
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.28/dial-0.4.28-linux-aarch64.tar.gz"
      sha256 "67e159baa6a6feb994a7496d0fe9935ebc098d43a5c9361457c3dd1b5920c59e"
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
