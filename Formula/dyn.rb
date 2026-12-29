class Dyn < Formula
  desc "Compiled systems programming language with explicit regions, zero GC, and self-contained SDK"
  homepage "https://17robots.github.io/dyn/"
  version "0.1.0-preview.99"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/dyn/releases/download/v0.1.0-preview.99/dyn-0.1.0-preview.99-macos-aarch64.tar.gz"
      sha256 "a500870981304799338609b12aae85d2c5fd91d026c9c08821827ea4c9717a7d"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/17robots/dyn/releases/download/v0.1.0-preview.99/dyn-0.1.0-preview.99-linux-x86_64-glibc2.39.tar.gz"
      sha256 "1478a5edcb5b26f690c142f9014d94f935cab8235f76eb1b8b1626607f8b54e4"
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
