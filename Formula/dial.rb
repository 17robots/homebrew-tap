class Dial < Formula
  desc "Shamir-sealed secrets manager, Vault Transit-compatible KMS, PKI CA, and TOTP vault"
  homepage "https://17robots.github.io/dial/"
  version "0.4.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.10/dial-0.4.10-macos-aarch64.tar.gz"
      sha256 "0dce07ebddefd1729be6961430da0734167cd87b222e4809d4a89f8735f31c0a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dial/releases/download/v0.4.10/dial-0.4.10-linux-x86_64.tar.gz"
      sha256 "ed8ed36adc00522502c7efa6c55692d4a9d0dc38a686d478e3f04a5ba41db52a"
    end
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.10/dial-0.4.10-linux-aarch64.tar.gz"
      sha256 "b7581c910cdfcb82b483b948557a0923f03f517e83ea707ad274925cb0f7d648"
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
