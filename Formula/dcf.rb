class Dcf < Formula
  desc "Typed configuration format, schema validator, and LSP for the 17robots suite"
  homepage "https://17robots.github.io/dcf/"
  version "0.18.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.18.2/dcf-0.18.2-macos-aarch64.tar.gz"
      sha256 "7e2e356e1131b322d3dfc24cc382605d32cfbdb079e86123b28dae4d021ab388"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/dcf/releases/download/v0.18.2/dcf-0.18.2-linux-x86_64.tar.gz"
      sha256 "2464fd3801d3591d9fb30528c162a20fe311475c877893ee29966329d1894515"
    end
    on_arm do
      url "https://github.com/17robots/dcf/releases/download/v0.18.2/dcf-0.18.2-linux-aarch64.tar.gz"
      sha256 "acc99bf7caf1c03660fea2a0fa38f575b02fda6a9d678fbb263d8886e3574869"
    end
  end

  def install
    bin.install Dir["bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dcf --version")
  end
end
