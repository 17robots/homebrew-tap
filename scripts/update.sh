#!/usr/bin/env bash
# Refresh one (or all) Homebrew formulas from official GitHub Releases checksums,
# verifying Ed25519 minisign signatures against 17robots/kit's pinned release key.
#
# Usage:
#   scripts/update.sh [tool[@tag]...]
#   scripts/update.sh dam desk
#   scripts/update.sh dyn dna
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ALL_TOOLS=(dcf dam desk dial door draw deck dna dyn)
TOOLS=("$@")
if [[ ${#TOOLS[@]} -eq 0 ]]; then
  TOOLS=("${ALL_TOOLS[@]}")
fi

# >>> kit release signature verification (matches kit/dyn/kit/scripts/install_verify.sh)
# Ed25519 keys trusted to sign releases (minisign public keys; kit's release_keys.txt).
KIT_RELEASE_KEYS=(
  "RWRKdZ5kBBYIE4uzvPmLWJJbB97SPP7NxGiTYpUy3BJaouSl7H5vx/ix" # key 13081604649E754A
)

kit_hex() { od -An -tx1 -v | tr -d ' \n'; }

# A key id as minisign shows it: the 8 bytes little-endian, upper-case hex.
kit_display_id() { awk '{ s = ""; for (i = length($0) - 1; i >= 1; i -= 2) s = s substr($0, i, 2); print toupper(s) }'; }

kit_names_release() {
  case "$(printf '\t%s\t' "$1")" in
    *$'\t'"release:$2"$'\t'*) return 0 ;;
    *) return 1 ;;
  esac
}

kit_openssl3() {
  case "$(openssl version 2>/dev/null)" in
    "OpenSSL "[3-9].* | "OpenSSL "[1-9][0-9].*) printf '' | openssl dgst -blake2b512 >/dev/null 2>&1 ;;
    *) return 1 ;;
  esac
}

# kit_verify_signature WORK SUMS SIG RELEASE: 0 verified (sets KIT_SIGNED_BY), 1 refused,
# 2 no tool to check it with.
KIT_SIGNED_BY=""
kit_verify_signature() {
  local work="$1" sums="$2" sig="$3" release="$4" key comment line id found=""
  if minisign -v >/dev/null 2>&1; then
    for key in "${KIT_RELEASE_KEYS[@]}"; do
      # -H: only prehashed signatures.
      if comment="$(minisign -H -Q -Vm "$sums" -x "$sig" -P "$key" 2>/dev/null)"; then
        if ! kit_names_release "$comment" "$release"; then
          echo "SHA256SUMS.txt.minisig is not for $release (trusted comment: $comment)" >&2
          return 1
        fi
        if printf '%s' "$key" | openssl base64 -d -A > "$work/key.raw" 2>/dev/null; then
          KIT_SIGNED_BY="$(head -c 10 "$work/key.raw" | tail -c 8 | kit_hex | kit_display_id)"
        else
          KIT_SIGNED_BY=""
        fi
        KIT_SIGNED_BY="${KIT_SIGNED_BY:-$key} (minisign)"
        return 0
      fi
    done
    echo "SHA256SUMS.txt.minisig does not verify against any trusted release key" >&2
    return 1
  fi
  kit_openssl3 || return 2
  sed -n 2p "$sig" | tr -d '\r\n' | openssl base64 -d -A > "$work/sig.raw" 2>/dev/null
  if [ "$(wc -c < "$work/sig.raw" | tr -d ' ')" != 74 ]; then
    echo "SHA256SUMS.txt.minisig is malformed" >&2
    return 1
  fi
  id="$(head -c 10 "$work/sig.raw" | tail -c 8 | kit_hex)"
  tail -c 64 "$work/sig.raw" > "$work/sig.bin"
  for key in "${KIT_RELEASE_KEYS[@]}"; do
    printf '%s' "$key" | openssl base64 -d -A > "$work/key.raw" 2>/dev/null || continue
    [ "$(wc -c < "$work/key.raw" | tr -d ' ')" = 42 ] || continue
    [ "$(head -c 10 "$work/key.raw" | tail -c 8 | kit_hex)" = "$id" ] || continue
    # An Ed25519 SubjectPublicKeyInfo: a fixed 12-byte prefix and the 32-byte key.
    { printf '\060\052\060\005\006\003\053\145\160\003\041\000'; tail -c 32 "$work/key.raw"; } > "$work/key.der"
    found=1
    break
  done
  if [ -z "$found" ]; then
    echo "SHA256SUMS.txt.minisig is signed by key $(printf '%s' "$id" | kit_display_id), which this script does not trust" >&2
    return 1
  fi
  case "$(head -c 2 "$work/sig.raw")" in
    ED) openssl dgst -blake2b512 -binary "$sums" > "$work/msg" ;;
    Ed) echo "SHA256SUMS.txt.minisig is a legacy (not prehashed) signature; refusing it" >&2; return 1 ;;
    *) echo "SHA256SUMS.txt.minisig: unsupported algorithm" >&2; return 1 ;;
  esac
  if ! openssl pkeyutl -verify -pubin -keyform DER -inkey "$work/key.der" -rawin \
    -in "$work/msg" -sigfile "$work/sig.bin" >/dev/null 2>&1; then
    echo "SHA256SUMS.txt.minisig does not match SHA256SUMS.txt" >&2
    return 1
  fi
  line="$(sed -n 3p "$sig" | tr -d '\r')"
  comment="${line#trusted comment: }"
  sed -n 4p "$sig" | tr -d '\r\n' | openssl base64 -d -A > "$work/global.bin" 2>/dev/null
  { cat "$work/sig.bin"; printf '%s' "$comment"; } > "$work/global.msg"
  if [ "$comment" = "$line" ] || ! openssl pkeyutl -verify -pubin -keyform DER -inkey "$work/key.der" \
    -rawin -in "$work/global.msg" -sigfile "$work/global.bin" >/dev/null 2>&1; then
    echo "SHA256SUMS.txt.minisig: the trusted comment signature does not match" >&2
    return 1
  fi
  if ! kit_names_release "$comment" "$release"; then
    echo "SHA256SUMS.txt.minisig is not for $release (trusted comment: $comment)" >&2
    return 1
  fi
  KIT_SIGNED_BY="$(printf '%s' "$id" | kit_display_id) (OpenSSL)"
  return 0
}
# <<< kit release signature verification

desc_for() {
  case "$1" in
    dcf)  echo "Typed configuration format, schema validator, and LSP for the 17robots suite" ;;
    dam)  echo "DCF-native Infrastructure as Code engine with built-in cloud and 17robots providers" ;;
    desk) echo "Single-binary container and workload orchestrator driven by typed DCF manifests" ;;
    dial) echo "Shamir-sealed secrets manager, Vault Transit-compatible KMS, PKI CA, and TOTP vault" ;;
    door) echo "Zero-trust private access gateway with JIT approvals, outbound connectors, and web app proxy" ;;
    draw) echo "Schema-checked OCI container and VM image builder with SBOM gates and Ed25519 signing" ;;
    deck) echo "Local task runner and approval-gated infrastructure & recipe pipeline server" ;;
    dna)  echo "Native modal code editor for desktop (OpenGL) and terminal (--tui) written in Dyn" ;;
    dyn)  echo "Compiled systems programming language with explicit regions, zero GC, and self-contained SDK" ;;
    *) echo "unknown tool: $1" >&2; exit 2 ;;
  esac
}

requires_signature() {
  case "$1" in
    dam|desk|dial|door|draw|deck) return 0 ;;
    *) return 1 ;;
  esac
}

resolve_tag() {
  local tool="$1" url="" json="" token="${GITHUB_TOKEN:-${GH_TOKEN:-}}"
  local -a api_headers=(-H "Accept: application/vnd.github+json")
  if [[ -n "$token" ]]; then
    api_headers+=(-H "Authorization: Bearer ${token}")
  fi

  case "$tool" in
    dyn|dna)
      json="$(curl -fsSL --proto '=https' --tlsv1.2 "${api_headers[@]}" "https://api.github.com/repos/17robots/${tool}/releases?per_page=10")"
      awk '
        {
          s = $0
          while (match(s, /"tag_name"[[:space:]]*:[[:space:]]*"[^"]+"/)) {
            tag = substr(s, RSTART, RLENGTH)
            sub(/.*"tag_name"[[:space:]]*:[[:space:]]*"/, "", tag)
            sub(/"$/, "", tag)
            after = substr(s, RSTART + RLENGTH)
            if (after ~ /"draft"[[:space:]]*:[[:space:]]*true/) {
              next_tag = index(after, "\"tag_name\"")
              draft_pos = index(after, "\"draft\"")
              if (draft_pos > 0 && (next_tag == 0 || draft_pos < next_tag)) {
                s = after
                continue
              }
            }
            print tag
            exit
          }
        }
      ' <<<"$json"
      ;;
    *)
      url="$(curl -fsSLI --proto '=https' --tlsv1.2 -o /dev/null -w '%{url_effective}' "https://github.com/17robots/${tool}/releases/latest")"
      printf '%s\n' "${url##*/}"
      ;;
  esac
}

verify_sums_signature() {
  local tool="$1" tag="$2" work="$3" base="$4" sums_file="$5" sums_name="$6"
  local release="17robots/${tool}@${tag}"
  local sig_file="${work}/${sums_name}.minisig"
  local rc=0

  if [[ "${ROBOTS17_INSECURE_SKIP_SIGNATURE:-}" == "1" ]]; then
    echo "WARNING: ROBOTS17_INSECURE_SKIP_SIGNATURE=1 is set: NOT checking signature for ${release}" >&2
    return 0
  fi

  if curl -fsSL --proto '=https' --tlsv1.2 "${base}/${sums_name}.minisig" -o "$sig_file" 2>/dev/null; then
    kit_verify_signature "$work" "$sums_file" "$sig_file" "$release" || rc=$?
    case "$rc" in
      0)
        echo "  verified ${sums_name}.minisig for ${release} (key ${KIT_SIGNED_BY})"
        return 0
        ;;
      2)
        echo "error: ${release} is signed, but neither minisign nor OpenSSL 3+ is installed to verify it" >&2
        echo "       install minisign (brew install minisign / apt install minisign) or set ROBOTS17_INSECURE_SKIP_SIGNATURE=1" >&2
        return 1
        ;;
      *)
        echo "error: refusing ${release} due to invalid Ed25519 signature" >&2
        return 1
        ;;
    esac
  fi

  if requires_signature "$tool"; then
    echo "error: refusing ${release}: missing ${sums_name}.minisig (required for ${tool})" >&2
    echo "       set ROBOTS17_INSECURE_SKIP_SIGNATURE=1 to override at your own risk" >&2
    return 1
  fi

  echo "  note: ${release} has no ${sums_name}.minisig yet; using ${sums_name} SHA-256 only" >&2
}

TMP_ROOT="$(mktemp -d "${TMPDIR:-/tmp}/homebrew-tap-update.XXXXXX")"
trap 'rm -rf "$TMP_ROOT"' EXIT

for spec in "${TOOLS[@]}"; do
  tool="${spec%%@*}"
  tag=""
  if [[ "$spec" == *@* ]]; then
    tag="${spec#*@}"
    [[ "$tag" == v* ]] || tag="v${tag}"
  fi

  desc="$(desc_for "$tool")"
  if [[ -z "$tag" ]]; then
    tag="$(resolve_tag "$tool")"
  fi
  if [[ -z "$tag" || ! "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+([.-][0-9A-Za-z]+)*$ ]]; then
    echo "error: invalid or unresolved release tag '${tag}' for ${tool}" >&2
    exit 1
  fi

  ver="${tag#v}"
  base="https://github.com/17robots/${tool}/releases/download/${tag}"
  work="${TMP_ROOT}/${tool}"
  mkdir -p "$work"

  sums_name="SHA256SUMS.txt"
  sums_file="${work}/${sums_name}"
  if ! curl -fsSL --proto '=https' --tlsv1.2 "${base}/${sums_name}" -o "$sums_file" 2>/dev/null; then
    if [[ "$tool" == "dyn" ]]; then
      sums_name="SHA256SUMS"
      sums_file="${work}/${sums_name}"
      curl -fsSL --proto '=https' --tlsv1.2 "${base}/${sums_name}" -o "$sums_file"
    else
      echo "error: could not download ${base}/${sums_name}" >&2
      exit 1
    fi
  fi

  verify_sums_signature "$tool" "$tag" "$work" "$base" "$sums_file" "$sums_name"

  mac_line=""
  x64_line=""
  arm_line=""
  if [[ "$tool" == "dyn" ]]; then
    mac_line="$(awk '{gsub(/\r/, ""); f=$2; sub(/^\*/, "", f); sub(/^.*\//, "", f); if (f ~ /macos-aarch64\.tar\.gz$/) {print tolower($1), f; exit}}' "$sums_file")"
    x64_line="$(awk '{gsub(/\r/, ""); f=$2; sub(/^\*/, "", f); sub(/^.*\//, "", f); if (f ~ /linux-x86_64(-glibc[0-9.]+)?\.tar\.gz$/) {print tolower($1), f; exit}}' "$sums_file")"
    arm_line="$(awk '{gsub(/\r/, ""); f=$2; sub(/^\*/, "", f); sub(/^.*\//, "", f); if (f ~ /linux-aarch64(-glibc[0-9.]+)?\.tar\.gz$/) {print tolower($1), f; exit}}' "$sums_file")"
  else
    mac_line="$(awk '{gsub(/\r/, ""); f=$2; sub(/^\*/, "", f); sub(/^.*\//, "", f); if (f ~ /macos-aarch64\.tar\.gz$/) {print tolower($1), f; exit}}' "$sums_file")"
    x64_line="$(awk '{gsub(/\r/, ""); f=$2; sub(/^\*/, "", f); sub(/^.*\//, "", f); if (f ~ /linux-x86_64\.tar\.gz$/) {print tolower($1), f; exit}}' "$sums_file")"
    arm_line="$(awk '{gsub(/\r/, ""); f=$2; sub(/^\*/, "", f); sub(/^.*\//, "", f); if (f ~ /linux-aarch64\.tar\.gz$/) {print tolower($1), f; exit}}' "$sums_file")"
  fi

  mac_sha="${mac_line%% *}"
  mac_file="${mac_line##* }"
  x64_sha="${x64_line%% *}"
  x64_file="${x64_line##* }"
  arm_sha="${arm_line%% *}"
  arm_file="${arm_line##* }"

  if [[ ! "$mac_sha" =~ ^[0-9a-f]{64}$ || ! "$mac_file" =~ ^[A-Za-z0-9._-]+\.tar\.gz$ ]]; then
    echo "error: invalid or missing macos-aarch64 entry in ${tool} ${tag} ${sums_name}" >&2
    exit 1
  fi
  if [[ ! "$x64_sha" =~ ^[0-9a-f]{64}$ || ! "$x64_file" =~ ^[A-Za-z0-9._-]+\.tar\.gz$ ]]; then
    echo "error: invalid or missing linux-x86_64 entry in ${tool} ${tag} ${sums_name}" >&2
    exit 1
  fi
  if [[ "$tool" != "dyn" && "$tool" != "dna" ]]; then
    if [[ ! "$arm_sha" =~ ^[0-9a-f]{64}$ || ! "$arm_file" =~ ^[A-Za-z0-9._-]+\.tar\.gz$ ]]; then
      echo "error: invalid or missing linux-aarch64 entry in ${tool} ${tag} ${sums_name}" >&2
      exit 1
    fi
  elif [[ -n "$arm_sha" || -n "$arm_file" ]]; then
    if [[ ! "$arm_sha" =~ ^[0-9a-f]{64}$ || ! "$arm_file" =~ ^[A-Za-z0-9._-]+\.tar\.gz$ ]]; then
      echo "error: invalid linux-aarch64 entry in ${tool} ${tag} ${sums_name}" >&2
      exit 1
    fi
  fi

  cls="$(tr '[:lower:]' '[:upper:]' <<<"${tool:0:1}")${tool:1}"
  license_line='license "MIT"'
  if [[ "$tool" == "dyn" ]]; then
    license_line='license any_of: ["MIT", "Apache-2.0"]'
  fi

  linux_arch_guard=""
  linux_arm_block=""
  if [[ -n "$arm_sha" && -n "$arm_file" ]]; then
    linux_arm_block=$'\n'"    on_arm do"$'\n'"      url \"${base}/${arm_file}\""$'\n'"      sha256 \"${arm_sha}\""$'\n'"    end"
  else
    linux_arch_guard=$'\n'"    depends_on arch: :x86_64"
  fi

  case "$tool" in
    dyn)
      install_body='    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/dyn"'
      test_body='    assert_match version.to_s, shell_output("#{bin}/dyn version")'
      ;;
    dna)
      install_body='    libexec.install Dir["*"]
    bin.install_symlink libexec/"dna"'
      test_body='    assert_match version.to_s, shell_output("#{bin}/dna --version")'
      ;;
    dcf)
      install_body='    bin.install Dir["bin/*"]
    if Utils.safe_popen_read(bin/"dcf", "--help").match?(/^\s+completions\b/)
      generate_completions_from_executable(bin/"dcf", "completions")
    end'
      test_body='    assert_match version.to_s, shell_output("#{bin}/dcf -V")'
      ;;
    *)
      install_body="    bin.install Dir[\"bin/*\"]
    generate_completions_from_executable(bin/\"${tool}\", \"completions\")"
      test_body="    assert_match version.to_s, shell_output(\"#{bin}/${tool} -V\")"
      ;;
  esac

  cat >"${work}/${tool}.rb" <<EOF
class ${cls} < Formula
  desc "${desc}"
  homepage "https://17robots.github.io/${tool}/"
  version "${ver}"
  ${license_line}

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "${base}/${mac_file}"
      sha256 "${mac_sha}"
    end
  end

  on_linux do${linux_arch_guard}
    on_intel do
      url "${base}/${x64_file}"
      sha256 "${x64_sha}"
    end${linux_arm_block}
  end

  def install
${install_body}
  end

  test do
${test_body}
  end
end
EOF
  mv -f "${work}/${tool}.rb" "${ROOT}/Formula/${tool}.rb"
  echo "updated Formula/${tool}.rb -> ${tag}"
done
