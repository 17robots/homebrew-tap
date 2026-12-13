class Dcf < Formula
  desc "Typed configuration format, schema validator, and LSP for the 17robots suite"
  homepage "https://17robots.github.io/dcf/"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.15.0/dcf-0.15.0-macos-aarch64.tar.gz"
      sha256 "329c9c006e1872b31ccc68eed52dfd71aba43101515c2b2e373028041d50002e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dcf/releases/download/v0.15.0/dcf-0.15.0-linux-x86_64.tar.gz"
      sha256 "d7823446aa0ce5ea0034fe9f47f5305ab183f87b8a65c3363acd3cf0121f9191"
    end
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.15.0/dcf-0.15.0-linux-aarch64.tar.gz"
      sha256 "a57849258da21360f357a1a6979787d3e8f79b4b1fb4485a42e64974fbf97dd2"
    end
  end

  def install
    bin.install Dir["bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dcf --version")
  end
end
