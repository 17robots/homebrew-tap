class Dcf < Formula
  desc "Typed configuration format, schema validator, and LSP for the 17robots suite"
  homepage "https://17robots.github.io/dcf/"
  version "0.15.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.15.1/dcf-0.15.1-macos-aarch64.tar.gz"
      sha256 "d84635252a3a598fb075d04f8326b336883800fdbaddd1c35f52b4f0ce97c324"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dcf/releases/download/v0.15.1/dcf-0.15.1-linux-x86_64.tar.gz"
      sha256 "47be344471a291738c9f6121cb84154fe733ac07403778e78e3d0ebb71df3d7e"
    end
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.15.1/dcf-0.15.1-linux-aarch64.tar.gz"
      sha256 "f6996ef9a55c52c46f6d29748215cb42e505bc1c78fccd2ce6d67ba3bbf8683e"
    end
  end

  def install
    bin.install Dir["bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dcf --version")
  end
end
