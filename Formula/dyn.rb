class Dyn < Formula
  desc "Compiled systems programming language with explicit regions, zero GC, and self-contained SDK"
  homepage "https://17robots.github.io/dyn/"
  version "0.1.0-preview.105"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/dyn/releases/download/v0.1.0-preview.105/dyn-0.1.0-preview.105-macos-aarch64.tar.gz"
      sha256 "a4db4b990dcde6e8dc3b6eb2f4af771851a6d56a9225b01524efce876cbbcfab"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/17robots/dyn/releases/download/v0.1.0-preview.105/dyn-0.1.0-preview.105-linux-x86_64-glibc2.39.tar.gz"
      sha256 "88d8d622e2428cdbae5ca218a8e81b65b80a42312cf96016a118ef4a3c07fb85"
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
