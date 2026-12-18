class Desk < Formula
  desc "Single-binary container and workload orchestrator driven by typed DCF manifests"
  homepage "https://17robots.github.io/desk/"
  version "0.28.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.11/desk-0.28.11-macos-aarch64.tar.gz"
      sha256 "7ef8b62d2a33f53b385c9da530f75e1b395b8dbceb37059b4d0af63d26f7c98d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/desk/releases/download/v0.28.11/desk-0.28.11-linux-x86_64.tar.gz"
      sha256 "c44f893b6558b9edc4211d8f0fee25aa4249ac3f4d7dc8551df70478f8b0cbfa"
    end
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.11/desk-0.28.11-linux-aarch64.tar.gz"
      sha256 "b57c8241ab20398e6ca850981b3349c70361aa7b63144ec96c7898e189cb3e25"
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
