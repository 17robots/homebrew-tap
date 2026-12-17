class Dcf < Formula
  desc "Typed configuration format, schema validator, and LSP for the 17robots suite"
  homepage "https://17robots.github.io/dcf/"
  version "0.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.18.0/dcf-0.18.0-macos-aarch64.tar.gz"
      sha256 "5293b6968a3e944d90c5eb2fb2b3552b19e56012c050ddd35a140a065e5df185"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dcf/releases/download/v0.18.0/dcf-0.18.0-linux-x86_64.tar.gz"
      sha256 "8d11272c3e02f954978fc637299715c8ece6b80c3d6fbf65b6e3095bd10d70d5"
    end
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.18.0/dcf-0.18.0-linux-aarch64.tar.gz"
      sha256 "cc7568c1365b7b584b07ca48a7b14591546fbcbec7a205c3a8f73d445641c670"
    end
  end

  def install
    bin.install Dir["bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dcf --version")
  end
end
