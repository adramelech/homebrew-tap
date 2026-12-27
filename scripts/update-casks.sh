#!/usr/bin/env bash
# Rewrites Casks/myxterm.rb (newest stable vX.Y.Z release) and Casks/myxterm@rc.rb (newest vX.Y.Z[-pre] release,
# pre-releases included) from the public releases of adramelech/MyXterm. "preview-<sha>" test builds are never used.
# Each DMG is downloaded and hashed here; when the release carries SHA256SUMS the hash must match that file too.
# A release with an Intel DMG (myxterm-macos-x86_64-<tag>.dmg, from MyXterm's ADR-0013) gets one cask for both
# architectures (`arch` + per-arch sha256); one without stays Apple-silicon-only (`depends_on arch: :arm64`).
set -euo pipefail
SRC=adramelech/MyXterm
cd "$(dirname "$0")/.."

releases=$(gh api "repos/$SRC/releases?per_page=100" \
  --jq '[.[] | select(.draft|not) | select(.tag_name|test("^v[0-9]+\\.[0-9]+\\.[0-9]+(-[0-9A-Za-z.-]+)?$"))]')
stable=$(jq -r '[.[] | select(.prerelease|not)] | sort_by(.published_at) | last | .tag_name // empty' <<<"$releases")
any=$(jq -r 'sort_by(.published_at) | last | .tag_name // empty' <<<"$releases")

# The SHA-256 of one release file, checked against the release's SHA256SUMS when it has one; empty if the file is absent.
file_sha() { # $1 tag, $2 file name
  local tag=$1 f=$2 tmp sha want
  tmp=$(mktemp -d)
  if ! gh release download "$tag" -R "$SRC" -p "$f" -D "$tmp" 2>/dev/null; then rm -rf "$tmp"; return 0; fi
  sha=$(shasum -a 256 "$tmp/$f" | cut -d' ' -f1)
  if gh release download "$tag" -R "$SRC" -p SHA256SUMS -D "$tmp" 2>/dev/null; then
    want=$(awk -v f="$f" '$2==f || $2=="*"f {print $1}' "$tmp/SHA256SUMS")
    if [[ -n "$want" && "$want" != "$sha" ]]; then echo "::error::$f hash does not match SHA256SUMS" >&2; rm -rf "$tmp"; exit 1; fi
  fi
  rm -rf "$tmp"
  echo "$sha"
}

render() { # $1 cask token, $2 tag, $3 output file
  local token=$1 tag=$2 out=$3 ver=${2#v} arm intel
  # Apple silicon (required) and Intel (from the first release that has one): one package per architecture.
  arm=$(file_sha "$tag" "myxterm-macos-arm64-${tag}.dmg")
  if [[ -z "$arm" ]]; then echo "skip $token: $tag has no myxterm-macos-arm64-${tag}.dmg"; return 0; fi
  intel=$(file_sha "$tag" "myxterm-macos-x86_64-${tag}.dmg")
  local extra="" strategy=":github_latest" name="MyXterm"
  if [[ $token == myxterm@rc ]]; then
    extra=$'\n  conflicts_with cask: "myxterm"'
    strategy=":github_releases"
    name="MyXterm (release candidates)"
  else
    extra=$'\n  conflicts_with cask: "myxterm@rc"'
  fi
  local head arch_req=""
  if [[ -n "$intel" ]]; then
    head="  arch arm: \"arm64\", intel: \"x86_64\"

  version \"$ver\"
  sha256 arm:   \"$arm\",
         intel: \"$intel\"

  url \"https://github.com/$SRC/releases/download/v#{version}/myxterm-macos-#{arch}-v#{version}.dmg\""
  else
    head="  version \"$ver\"
  sha256 \"$arm\"

  url \"https://github.com/$SRC/releases/download/v#{version}/myxterm-macos-arm64-v#{version}.dmg\""
    arch_req=$'\n  depends_on arch: :arm64'
  fi
  cat > "$out" <<RUBY
cask "$token" do
$head
  name "$name"
  desc "Free, open-source SSH, RDP, VNC, serial and SFTP workstation"
  homepage "https://myxterm.org/"

  livecheck do
    url :url
    strategy $strategy
  end
$extra$arch_req
  depends_on macos: :ventura

  app "MyXterm.app"

  # Removes your saved sessions and settings: only with \`brew uninstall --zap\`. ~/.ssh is never touched.
  zap trash: [
    "~/Library/Application Support/MyXterm",
    "~/Library/Caches/MyXterm",
    "~/Library/Preferences/org.myxterm.MyXterm.plist",
    "~/Library/Saved Application State/org.myxterm.MyXterm.savedState",
  ]
end
RUBY
  echo "$token -> $ver (arm64 $arm${intel:+, x86_64 $intel})"
}

[[ -n "$stable" ]] && render myxterm "$stable" Casks/myxterm.rb || echo "no stable release yet"
[[ -n "$any" ]] && render myxterm@rc "$any" "Casks/myxterm@rc.rb" || echo "no release yet"
