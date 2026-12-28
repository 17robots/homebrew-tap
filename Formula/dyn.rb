class Dyn < Formula
  desc "Compiled systems programming language with explicit regions, zero GC, and self-contained SDK"
  homepage "https://17robots.github.io/dyn/"
  version "0.1.0-preview.100"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/dyn/releases/download/v0.1.0-preview.100/dyn-0.1.0-preview.100-macos-aarch64.tar.gz"
      sha256 "b34670929693e4f7cb9486d4b9729a05287d7877d5cd13b8052488915b01628e"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/17robots/dyn/releases/download/v0.1.0-preview.100/dyn-0.1.0-preview.100-linux-x86_64-glibc2.39.tar.gz"
      sha256 "da40b3a458d5f3ecdd389bf4526ae29be451b05513c33801d4312e2aeb1c983b"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/dyn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dyn version")
  end
end
