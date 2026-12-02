#!/usr/bin/env bash
# Rewrites Casks/myxterm.rb (newest stable vX.Y.Z release) and Casks/myxterm@rc.rb (newest vX.Y.Z[-pre] release,
# pre-releases included) from the public releases of adramelech/MyXterm. "preview-<sha>" test builds are never used.
# Each DMG is downloaded and hashed here; when the release carries SHA256SUMS the hash must match that file too.
set -euo pipefail
SRC=adramelech/MyXterm
cd "$(dirname "$0")/.."

releases=$(gh api "repos/$SRC/releases?per_page=100" \
  --jq '[.[] | select(.draft|not) | select(.tag_name|test("^v[0-9]+\\.[0-9]+\\.[0-9]+(-[0-9A-Za-z.-]+)?$"))]')
stable=$(jq -r '[.[] | select(.prerelease|not)] | sort_by(.published_at) | last | .tag_name // empty' <<<"$releases")
any=$(jq -r 'sort_by(.published_at) | last | .tag_name // empty' <<<"$releases")

render() { # $1 cask token, $2 tag, $3 output file
  local token=$1 tag=$2 out=$3 ver=${2#v} dmg tmp sha sums want
  dmg="myxterm-macos-arm64-${tag}.dmg"
  tmp=$(mktemp -d)
  if ! gh release download "$tag" -R "$SRC" -p "$dmg" -D "$tmp" 2>/dev/null; then
    echo "skip $token: $tag has no $dmg"; rm -rf "$tmp"; return 0
  fi
  sha=$(shasum -a 256 "$tmp/$dmg" | cut -d' ' -f1)
  if gh release download "$tag" -R "$SRC" -p SHA256SUMS -D "$tmp" 2>/dev/null; then
    want=$(awk -v f="$dmg" '$2==f || $2=="*"f {print $1}' "$tmp/SHA256SUMS")
    if [[ -n "$want" && "$want" != "$sha" ]]; then echo "::error::$dmg hash does not match SHA256SUMS"; exit 1; fi
  fi
  rm -rf "$tmp"
  local extra="" strategy=":github_latest" name="MyXterm"
  if [[ $token == myxterm@rc ]]; then
    extra=$'\n  conflicts_with cask: "myxterm"'
    strategy=":github_releases"
    name="MyXterm (release candidates)"
  else
    extra=$'\n  conflicts_with cask: "myxterm@rc"'
  fi
  cat > "$out" <<RUBY
cask "$token" do
  version "$ver"
  sha256 "$sha"

  url "https://github.com/$SRC/releases/download/v#{version}/myxterm-macos-arm64-v#{version}.dmg",
      verified: "github.com/$SRC/"
  name "$name"
  desc "Free, open-source SSH, RDP, serial and SFTP workstation"
  homepage "https://myxterm.org/"

  livecheck do
    url :url
    strategy $strategy
  end
$extra
  depends_on arch: :arm64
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
  echo "$token -> $ver ($sha)"
}

[[ -n "$stable" ]] && render myxterm "$stable" Casks/myxterm.rb || echo "no stable release yet"
[[ -n "$any" ]] && render myxterm@rc "$any" "Casks/myxterm@rc.rb" || echo "no release yet"
