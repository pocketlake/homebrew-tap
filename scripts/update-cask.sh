#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: scripts/update-cask.sh <cue|tuck> <version>

Fetch the official macOS arm64 DMG for the given release version,
verify its SHA-256 checksum, and update Casks/<cask>.rb in place.

Examples:
  scripts/update-cask.sh cue 2.0.0
  scripts/update-cask.sh tuck 0.3.2
  scripts/update-cask.sh tuck v0.3.2
EOF
}

if [[ $# -ne 2 ]]; then
  usage >&2
  exit 1
fi

CASK="$1"
RAW_VERSION="$2"
VERSION="${RAW_VERSION#v}"

if [[ ! "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+([.-][0-9A-Za-z.+-]+)?$ ]]; then
  echo "Error: invalid version '$RAW_VERSION' (expected semver like 0.3.2 or v0.3.2)" >&2
  exit 1
fi

case "$CASK" in
  cue)
    REPO="pocketlake/cue"
    ASSET="Cue-${VERSION}-macos-arm64.dmg"
    ;;
  tuck)
    REPO="pocketlake/tuck"
    ASSET="Tuck-${VERSION}-macos-arm64.dmg"
    ;;
  *)
    echo "Error: unsupported cask '$CASK' (expected 'cue' or 'tuck')" >&2
    usage >&2
    exit 1
    ;;
esac

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
CASK_FILE="${ROOT_DIR}/Casks/${CASK}.rb"

if [[ ! -f "$CASK_FILE" ]]; then
  echo "Error: cask file not found: $CASK_FILE" >&2
  exit 1
fi

BASE_URL="https://github.com/${REPO}/releases/download/v${VERSION}"
DMG_URL="${BASE_URL}/${ASSET}"
SUMS_URL="${BASE_URL}/SHA256SUMS.txt"

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

DMG_PATH="${TMP_DIR}/${ASSET}"
SUMS_PATH="${TMP_DIR}/SHA256SUMS.txt"

echo "Downloading ${DMG_URL} ..."
curl -fsSL -o "$DMG_PATH" "$DMG_URL"

if command -v shasum >/dev/null 2>&1; then
  SHA256="$(shasum -a 256 "$DMG_PATH" | awk '{print $1}')"
elif command -v sha256sum >/dev/null 2>&1; then
  SHA256="$(sha256sum "$DMG_PATH" | awk '{print $1}')"
else
  echo "Error: neither shasum nor sha256sum is available" >&2
  exit 1
fi

if [[ ! "$SHA256" =~ ^[0-9a-f]{64}$ ]]; then
  echo "Error: computed invalid SHA-256: '$SHA256'" >&2
  exit 1
fi

if curl -fsSL -o "$SUMS_PATH" "$SUMS_URL" 2>/dev/null; then
  EXPECTED_SHA="$(awk -v asset="$ASSET" '$2 == asset { print $1 }' "$SUMS_PATH")"
  if [[ -n "$EXPECTED_SHA" && "$EXPECTED_SHA" != "$SHA256" ]]; then
    echo "Error: SHA-256 mismatch against SHA256SUMS.txt!" >&2
    echo "  computed: $SHA256" >&2
    echo "  expected: $EXPECTED_SHA" >&2
    exit 1
  fi
  echo "Verified against SHA256SUMS.txt: ${SHA256}"
else
  echo "Computed SHA-256: ${SHA256} (SHA256SUMS.txt not found, skipped cross-check)"
fi

ruby -e '
  path, version, sha256 = ARGV
  content = File.read(path)
  v_updated = content.sub(/^(\s*version\s+)"[^"]+"/, "\\1\"#{version}\"")
  raise "Failed to locate version stanza in #{path}" if v_updated == content && !content.include?("version \"#{version}\"")
  s_updated = v_updated.sub(/^(\s*sha256\s+)"[0-9a-f]{64}"/, "\\1\"#{sha256}\"")
  raise "Failed to locate sha256 stanza in #{path}" if s_updated == v_updated && !v_updated.include?("sha256 \"#{sha256}\"")
  File.write(path, s_updated)
' "$CASK_FILE" "$VERSION" "$SHA256"

ruby -c "$CASK_FILE" >/dev/null

echo "Updated ${CASK_FILE} -> version ${VERSION} (sha256 ${SHA256})"
