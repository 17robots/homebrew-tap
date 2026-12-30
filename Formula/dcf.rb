class Dcf < Formula
  desc "Typed configuration format, schema validator, and LSP for the 17robots suite"
  homepage "https://17robots.github.io/dcf/"
  version "0.18.17"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.18.17/dcf-0.18.17-macos-aarch64.tar.gz"
      sha256 "62f8eb9826b104053f2fabe59c5d764542a63c40ee3bf569ddf5cec06a565a1f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dcf/releases/download/v0.18.17/dcf-0.18.17-linux-x86_64.tar.gz"
      sha256 "07ce0c3fefb535d4149d74ce9c2ce706d58ad398eb512b7e9f45e18df74c81c5"
    end
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.18.17/dcf-0.18.17-linux-aarch64.tar.gz"
      sha256 "badc10bfdcee13cb32bc4bfa609f71b3afe69998e3f335698bf35d86761a4309"
    end
  end

  def install
    bin.install Dir["bin/*"]
    if Utils.safe_popen_read(bin/"dcf", "--help").match?(/^\s+completions\b/)
      generate_completions_from_executable(bin/"dcf", "completions")
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dcf -V")
  end
end
