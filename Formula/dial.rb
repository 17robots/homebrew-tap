class Dial < Formula
  desc "Shamir-sealed secrets manager, Vault Transit-compatible KMS, PKI CA, and TOTP vault"
  homepage "https://17robots.github.io/dial/"
  version "0.4.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.15/dial-0.4.15-macos-aarch64.tar.gz"
      sha256 "0c3f5237b6dc180195562c81651fbed974862584f47ef94ef5499671c72a7fe2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dial/releases/download/v0.4.15/dial-0.4.15-linux-x86_64.tar.gz"
      sha256 "2891241a2f279f8a98221bc7ade049ec761cc261e6eaccd988d2f497ff29153b"
    end
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.15/dial-0.4.15-linux-aarch64.tar.gz"
      sha256 "4a6203e26c975517c2a803d25019d03b5c1b6e746fe5c8c3bd14aa9caa683828"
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
