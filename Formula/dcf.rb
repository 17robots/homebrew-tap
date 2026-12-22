class Dcf < Formula
  desc "Typed configuration format, schema validator, and LSP for the 17robots suite"
  homepage "https://17robots.github.io/dcf/"
  version "0.18.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.18.10/dcf-0.18.10-macos-aarch64.tar.gz"
      sha256 "07d4040311db76ec32f680fd9f51622fc6669cb7791d819054c84fce583fb0dc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dcf/releases/download/v0.18.10/dcf-0.18.10-linux-x86_64.tar.gz"
      sha256 "04a9405ff1c979014b4d2d62721118779a41f5be0ecf004e66685e669bf68016"
    end
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.18.10/dcf-0.18.10-linux-aarch64.tar.gz"
      sha256 "2aece5fa805a54abaa7daa53ec8d1786e3df52de5e9eef2319bbdae21bb150f9"
    end
  end

  def install
    bin.install Dir["bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dcf --version")
  end
end
