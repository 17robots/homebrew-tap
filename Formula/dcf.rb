class Dcf < Formula
  desc "Typed configuration format, schema validator, and LSP for the 17robots suite"
  homepage "https://17robots.github.io/dcf/"
  version "0.18.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.18.1/dcf-0.18.1-macos-aarch64.tar.gz"
      sha256 "294e7ad6f7c049f8250bc01a8d540053cc1ea8f0e0f692d807c68c73e4efd148"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dcf/releases/download/v0.18.1/dcf-0.18.1-linux-x86_64.tar.gz"
      sha256 "85c9ce2d0ea461cb900822b1a41e26863a78f0eb6e7dbfb73620e7d36254e824"
    end
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.18.1/dcf-0.18.1-linux-aarch64.tar.gz"
      sha256 "8b74e16f2b0c7f44ca1836fa5b19902cf1b93221fd4d3d027682a32415107319"
    end
  end

  def install
    bin.install Dir["bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dcf --version")
  end
end
