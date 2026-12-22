class Dial < Formula
  desc "Shamir-sealed secrets manager, Vault Transit-compatible KMS, PKI CA, and TOTP vault"
  homepage "https://17robots.github.io/dial/"
  version "0.4.21"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.21/dial-0.4.21-macos-aarch64.tar.gz"
      sha256 "33d3cb61512b2ee770bb9e19d5cc40e3f85a13ec46dc5f7a01a83a3f586f8048"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dial/releases/download/v0.4.21/dial-0.4.21-linux-x86_64.tar.gz"
      sha256 "a93343834efdec8d473281a9478b5b44923fb5af36883c99da9fc4f291b645e4"
    end
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.21/dial-0.4.21-linux-aarch64.tar.gz"
      sha256 "602cfe99484c0cd5891ebea6e3c4364311e3b9cd9ccffdaf7d8eeda2a9218cb5"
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
