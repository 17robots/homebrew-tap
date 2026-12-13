class Dial < Formula
  desc "Shamir-sealed secrets manager, Vault Transit-compatible KMS, PKI CA, and TOTP vault"
  homepage "https://17robots.github.io/dial/"
  version "0.4.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.7/dial-0.4.7-macos-aarch64.tar.gz"
      sha256 "8ac095ecce9b8a8861f866030eaae3418bbed1ad22a1322c7a1342edd535be7b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dial/releases/download/v0.4.7/dial-0.4.7-linux-x86_64.tar.gz"
      sha256 "5e03e7eecdb8bcd873a72dd8170f5ef5fda60776470d59c4f9060a96ce6de13c"
    end
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.7/dial-0.4.7-linux-aarch64.tar.gz"
      sha256 "aa8cc832268c7f5df012e10364507937498f27bb779b50f8f0d44ad2d270b772"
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
