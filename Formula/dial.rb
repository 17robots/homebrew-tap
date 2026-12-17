class Dial < Formula
  desc "Shamir-sealed secrets manager, Vault Transit-compatible KMS, PKI CA, and TOTP vault"
  homepage "https://17robots.github.io/dial/"
  version "0.4.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.12/dial-0.4.12-macos-aarch64.tar.gz"
      sha256 "7c74abda374ed95c0b1e2b5e365f57caa08ab86e62824b3edf818558dfc61ece"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dial/releases/download/v0.4.12/dial-0.4.12-linux-x86_64.tar.gz"
      sha256 "60169bc86715302478640ee06325d35295038a0dc379548857188818e6e82fbb"
    end
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.12/dial-0.4.12-linux-aarch64.tar.gz"
      sha256 "20d325bb3d4df824071b55701f244971c4a24dd1ba46113a9f351e59a9d86ec9"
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
