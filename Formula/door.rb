class Door < Formula
  desc "Zero-trust private access gateway with JIT approvals, outbound connectors, and web app proxy"
  homepage "https://17robots.github.io/door/"
  version "0.8.25"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.25/door-0.8.25-macos-aarch64.tar.gz"
      sha256 "32cfed92cec6698a82ca344f6621d54ea8f6d95f114464b2466679a44e38df35"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/door/releases/download/v0.8.25/door-0.8.25-linux-x86_64.tar.gz"
      sha256 "00703d7ab972e51da80434a9c0c04da7d442724bd3f7e39fcf012a175f39c6dd"
    end
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.25/door-0.8.25-linux-aarch64.tar.gz"
      sha256 "f36e9134a2ad9d99246a16ca18e8f92086616e0d6df3088435a1a2f3e6f34193"
    end
  end

  def install
    bin.install Dir["bin/*"]
    generate_completions_from_executable(bin/"door", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/door -V")
  end
end
