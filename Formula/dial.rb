class Dial < Formula
  desc "Shamir-sealed secrets manager, Vault Transit-compatible KMS, PKI CA, and TOTP vault"
  homepage "https://17robots.github.io/dial/"
  version "0.4.17"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.17/dial-0.4.17-macos-aarch64.tar.gz"
      sha256 "bfa7c86190558c994e0c30fb1760a4a8b72bd2afbb7c43a22bac4b2026087e17"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dial/releases/download/v0.4.17/dial-0.4.17-linux-x86_64.tar.gz"
      sha256 "ad94abedfeb98c3e5a90edc8cf01c7d7c29a1b57c9f8b370a830ec9a35a90b41"
    end
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.17/dial-0.4.17-linux-aarch64.tar.gz"
      sha256 "8c97c175a2906336842914c75e9036ec2974bf7e98263458df7abe03f567436d"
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
