class Dna < Formula
  desc "Native modal code editor for desktop (OpenGL) and terminal (--tui) written in Dyn"
  homepage "https://17robots.github.io/dna/"
  version "0.1.0-preview.63"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/dna/releases/download/v0.1.0-preview.63/dna-preview-macos-aarch64.tar.gz"
      sha256 "4549c57dc0168b99354abae21e4fa6387c05ba0cc4bf13d08dccd1352f1c4736"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/17robots/dna/releases/download/v0.1.0-preview.63/dna-preview-linux-x86_64.tar.gz"
      sha256 "1b45c889ce1ddb6a5e081db48e7b9ff183637c55b4289934927878e3c41b2707"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"dna"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dna --version")
  end
end
