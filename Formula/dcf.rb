class Dcf < Formula
  desc "Typed configuration format, schema validator, and LSP for the 17robots suite"
  homepage "https://17robots.github.io/dcf/"
  version "0.18.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.18.15/dcf-0.18.15-macos-aarch64.tar.gz"
      sha256 "65352710d1c4f9dd2c3c909daa042c548c9586fef6efbd5f95473300b4485952"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dcf/releases/download/v0.18.15/dcf-0.18.15-linux-x86_64.tar.gz"
      sha256 "24793e6698502f4923c0af602093ea0ec89e796e246a256e57c35ff43b744767"
    end
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.18.15/dcf-0.18.15-linux-aarch64.tar.gz"
      sha256 "5a06fa6647d100571d11a8d15bf8479c03b85b27b671a9e74035294a2c43e70f"
    end
  end

  def install
    bin.install Dir["bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dcf --version")
  end
end
