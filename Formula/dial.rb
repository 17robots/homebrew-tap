class Dial < Formula
  desc "Shamir-sealed secrets manager, Vault Transit-compatible KMS, PKI CA, and TOTP vault"
  homepage "https://17robots.github.io/dial/"
  version "0.4.27"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.27/dial-0.4.27-macos-aarch64.tar.gz"
      sha256 "594152779ba228e490e9cc10ba4b713b5ec1e241e81cac9b3d775f1874aae41d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dial/releases/download/v0.4.27/dial-0.4.27-linux-x86_64.tar.gz"
      sha256 "a653d225a02fb7cc5b052be9aeaa4b9032b88c87e4896be28fcd8a0cdf0734ab"
    end
    on_arm do
      url "https://github.com/17robots/dial/releases/download/v0.4.27/dial-0.4.27-linux-aarch64.tar.gz"
      sha256 "c4efbbf502820ca0aab893af81b427022443fcc5be1c79de16f1f97990cb4582"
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
