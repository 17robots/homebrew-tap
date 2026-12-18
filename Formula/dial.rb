class Dial < Formula
  desc "Shamir-sealed secrets manager, Vault Transit-compatible KMS, PKI CA, and TOTP vault"
  homepage "https://17robots.github.io/dial/"
  version "0.4.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.14/dial-0.4.14-macos-aarch64.tar.gz"
      sha256 "11958d22039c199300f1b68a75c892440e602782c110068311623288e46561fd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dial/releases/download/v0.4.14/dial-0.4.14-linux-x86_64.tar.gz"
      sha256 "a8c74a8864a57e106f75e853f62eedd5ec59d32b1a0f81fe106699389bb53496"
    end
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.14/dial-0.4.14-linux-aarch64.tar.gz"
      sha256 "06a2c0a67fca49dbea59c326d79d3cb1d457b86057fdf5d61e192a35a692c136"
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
