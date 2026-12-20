class Desk < Formula
  desc "Single-binary container and workload orchestrator driven by typed DCF manifests"
  homepage "https://17robots.github.io/desk/"
  version "0.28.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.14/desk-0.28.14-macos-aarch64.tar.gz"
      sha256 "62b9d0a722ffe216ba5eb6975bd51a85906612be47b3a3de8325ea478ad744ee"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/desk/releases/download/v0.28.14/desk-0.28.14-linux-x86_64.tar.gz"
      sha256 "8998182a92136066abbbbead1abfbb9a200ebef4350f59ac1366b58c8a44e6c7"
    end
    on_arm do
      url "https://github.com/17robots/desk/releases/download/v0.28.14/desk-0.28.14-linux-aarch64.tar.gz"
      sha256 "981377b582ab08b22bf43a8ad3090fc89ab9d2bdf2888bf648becd172ea21aac"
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
