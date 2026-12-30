class Dyn < Formula
  desc "Compiled systems programming language with explicit regions, zero GC, and self-contained SDK"
  homepage "https://17robots.github.io/dyn/"
  version "0.1.0-preview.101"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/dyn/releases/download/v0.1.0-preview.101/dyn-0.1.0-preview.101-macos-aarch64.tar.gz"
      sha256 "eaa9549595d002139dbb679bb8df38edc9ccba8f35b32c2ca9270a6075b5aae4"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/17robots/dyn/releases/download/v0.1.0-preview.101/dyn-0.1.0-preview.101-linux-x86_64-glibc2.39.tar.gz"
      sha256 "f4288526e9719c20d195d0b7d8687791036db6becd97a43c43923264c08e6586"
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
