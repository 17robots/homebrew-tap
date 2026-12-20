class Dcf < Formula
  desc "Typed configuration format, schema validator, and LSP for the 17robots suite"
  homepage "https://17robots.github.io/dcf/"
  version "0.18.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.18.6/dcf-0.18.6-macos-aarch64.tar.gz"
      sha256 "89915dfb84a6c0df82a6ea4cf2c1cee8db92508eb3f6639ec74868e7514cbe54"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dcf/releases/download/v0.18.6/dcf-0.18.6-linux-x86_64.tar.gz"
      sha256 "76bed01606b9fd713b2d924c6cfd5a49a4c1a824ae0ce56460fb744ccc68f5cc"
    end
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.18.6/dcf-0.18.6-linux-aarch64.tar.gz"
      sha256 "f195504ca208828cde1f21c0d39ab101375e291e1c39efc267d398c5d8e793dc"
    end
  end

  def install
    bin.install Dir["bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dcf --version")
  end
end
