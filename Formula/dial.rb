class Dial < Formula
  desc "Shamir-sealed secrets manager, Vault Transit-compatible KMS, PKI CA, and TOTP vault"
  homepage "https://17robots.github.io/dial/"
  version "0.4.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.8/dial-0.4.8-macos-aarch64.tar.gz"
      sha256 "b9b0ab9f828d3f01c567b3d7fe715575d8108d743b42657ab722d6b526614d21"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dial/releases/download/v0.4.8/dial-0.4.8-linux-x86_64.tar.gz"
      sha256 "c640a296c965f6bb423a34108673ba1445f7fdd604c59e4a2fdcd2fa33317530"
    end
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.8/dial-0.4.8-linux-aarch64.tar.gz"
      sha256 "c9f52e84cae5c37168424be4d07a71645c743a6c2b8de6c0e0b08c52f0a50c2c"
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
