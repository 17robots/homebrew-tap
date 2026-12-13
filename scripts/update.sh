#!/usr/bin/env bash
# Refresh one (or all) Homebrew formulas from official GitHub Releases SHA256SUMS.txt.
# Usage: scripts/update.sh [tool...]
set -euo pipefail

ALL_TOOLS=(dcf dam desk dial door draw deck)
TOOLS=("$@")
if [[ ${#TOOLS[@]} -eq 0 ]]; then
  TOOLS=("${ALL_TOOLS[@]}")
fi

desc_for() {
  case "$1" in
    dcf)  echo "Typed configuration format, schema validator, and LSP for the 17robots suite" ;;
    dam)  echo "DCF-native Infrastructure as Code engine with built-in cloud and 17robots providers" ;;
    desk) echo "Single-binary container and workload orchestrator driven by typed DCF manifests" ;;
    dial) echo "Shamir-sealed secrets manager, Vault Transit-compatible KMS, PKI CA, and TOTP vault" ;;
    door) echo "Zero-trust private access gateway with JIT approvals, outbound connectors, and web app proxy" ;;
    draw) echo "Schema-checked OCI container and VM image builder with SBOM gates and Ed25519 signing" ;;
    deck) echo "Local task runner and approval-gated infrastructure & recipe pipeline server" ;;
    *) echo "unknown tool: $1" >&2; exit 2 ;;
  esac
}

for tool in "${TOOLS[@]}"; do
  sums=$(curl -fsSL "https://github.com/17robots/${tool}/releases/latest/download/SHA256SUMS.txt")
  mac_line=$(awk '$2 ~ /macos-aarch64\.tar\.gz$/ {print; exit}' <<<"$sums")
  x64_line=$(awk '$2 ~ /linux-x86_64\.tar\.gz$/ {print; exit}' <<<"$sums")
  arm_line=$(awk '$2 ~ /linux-aarch64\.tar\.gz$/ {print; exit}' <<<"$sums")

  mac_sha=${mac_line%% *}
  mac_file=${mac_line##* }
  x64_sha=${x64_line%% *}
  x64_file=${x64_line##* }
  arm_sha=${arm_line%% *}
  arm_file=${arm_line##* }

  ver=${x64_file#"${tool}-"}
  ver=${ver%-linux-x86_64.tar.gz}
  cls="$(tr '[:lower:]' '[:upper:]' <<<"${tool:0:1}")${tool:1}"
  desc=$(desc_for "$tool")

  comp_line=""
  ver_flag="-V"
  if [[ "$tool" == "dcf" ]]; then
    ver_flag="--version"
  else
    comp_line=$'\n    generate_completions_from_executable(bin/"'"${tool}"'", "completions")'
  fi

  cat >"Formula/${tool}.rb" <<EOF
class ${cls} < Formula
  desc "${desc}"
  homepage "https://17robots.github.io/${tool}/"
  version "${ver}"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/17robots/${tool}/releases/download/v${ver}/${mac_file}"
      sha256 "${mac_sha}"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/17robots/${tool}/releases/download/v${ver}/${x64_file}"
      sha256 "${x64_sha}"
    end
    on_arm do
      url "https://github.com/17robots/${tool}/releases/download/v${ver}/${arm_file}"
      sha256 "${arm_sha}"
    end
  end

  def install
    bin.install Dir["bin/*"]${comp_line}
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/${tool} ${ver_flag}")
  end
end
EOF
  echo "updated Formula/${tool}.rb -> v${ver}"
done
