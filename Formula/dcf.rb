class Dcf < Formula
  desc "Typed configuration format, schema validator, and LSP for the 17robots suite"
  homepage "https://17robots.github.io/dcf/"
  version "0.18.16"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.18.16/dcf-0.18.16-macos-aarch64.tar.gz"
      sha256 "7458c42cc7a75c67ac3288307e5754b10d458fb51a8112b4394262020e83a4ba"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dcf/releases/download/v0.18.16/dcf-0.18.16-linux-x86_64.tar.gz"
      sha256 "dce0a7585e15224cb7518b1f5daa3b49d166dd3d3e12f5850784c8f4c92acdb5"
    end
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.18.16/dcf-0.18.16-linux-aarch64.tar.gz"
      sha256 "a5f50d3e017d44f48fddbcae9473177455fdc440a679a3ce0c3b653494a839e0"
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
