class Door < Formula
  desc "Zero-trust private access gateway with JIT approvals, outbound connectors, and web app proxy"
  homepage "https://17robots.github.io/door/"
  version "0.8.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.7/door-0.8.7-macos-aarch64.tar.gz"
      sha256 "6f041c4e5624775b3096e585218da429fd58132ae8a8aa3deaa8d35d919dcd94"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/door/releases/download/v0.8.7/door-0.8.7-linux-x86_64.tar.gz"
      sha256 "58c916697554fb58985d54ecb55af025fc3a80a21fea561558e786652676e383"
    end
    on_arm do
      url "https://github.com/17robots/door/releases/download/v0.8.7/door-0.8.7-linux-aarch64.tar.gz"
      sha256 "7daa9edccda01da4f1ae542d3b2b1c55d28564f451842376c8738a1f86bea203"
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
