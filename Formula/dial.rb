class Dial < Formula
  desc "Shamir-sealed secrets manager, Vault Transit-compatible KMS, PKI CA, and TOTP vault"
  homepage "https://17robots.github.io/dial/"
  version "0.4.26"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.26/dial-0.4.26-macos-aarch64.tar.gz"
      sha256 "60579b111275edb2166c1a1b680a4b9790785a08f27ecb69b7ddc1b607fe9894"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dial/releases/download/v0.4.26/dial-0.4.26-linux-x86_64.tar.gz"
      sha256 "0f74ea35732df7c5380b22403d6995183c5421fa794f9fe10ec0c7b3383d882e"
    end
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.26/dial-0.4.26-linux-aarch64.tar.gz"
      sha256 "f058a28d91ec327ddea4c2578ad52ea75b0a3185b1afe9f5e5d2779735ed4418"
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
