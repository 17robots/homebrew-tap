class Desk < Formula
  desc "Single-binary container and workload orchestrator driven by typed DCF manifests"
  homepage "https://17robots.github.io/desk/"
  version "0.28.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.8/desk-0.28.8-macos-aarch64.tar.gz"
      sha256 "d77186f6a31f789f899ec6a85c33d728ec5f12cb0210506669df592b67a44e30"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/desk/releases/download/v0.28.8/desk-0.28.8-linux-x86_64.tar.gz"
      sha256 "d431f36eb5b3420a87f28c4a99af2a1193441dbf8bee200a29d8162aaf9a39c2"
    end
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.8/desk-0.28.8-linux-aarch64.tar.gz"
      sha256 "ca8e2ea0780009f30872709664af060bc71f2d2decaac6dfc88e71c9c5140377"
    end
  end

  def install
    bin.install Dir["bin/*"]
    generate_completions_from_executable(bin/"desk", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/desk -V")
  end
end
