class Desk < Formula
  desc "Single-binary container and workload orchestrator driven by typed DCF manifests"
  homepage "https://17robots.github.io/desk/"
  version "0.28.25"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.25/desk-0.28.25-macos-aarch64.tar.gz"
      sha256 "8df0032f43fd479afdd0de612c4de08467a1f61cb0b97561c5a008379fe9687d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/desk/releases/download/v0.28.25/desk-0.28.25-linux-x86_64.tar.gz"
      sha256 "e227daba520f533809c0edea67c37b49e56047f327f23f2f51f74a7237d0ff32"
    end
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.25/desk-0.28.25-linux-aarch64.tar.gz"
      sha256 "6a719bfa9d5abf53dc4a607f71ca63ff8a15f0e3968b28c59dd723e3f783d7fd"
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
