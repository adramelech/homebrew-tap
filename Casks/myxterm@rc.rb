cask "myxterm@rc" do
  version "0.1.0-rc.4"
  sha256 "8c028b67b79adb7f69f5f2faf42d1ce18fa98e553a85ec83d85295ee48f25f3f"

  url "https://github.com/adramelech/MyXterm/releases/download/v#{version}/myxterm-macos-arm64-v#{version}.dmg",
      verified: "github.com/adramelech/MyXterm/"
  name "MyXterm (release candidates)"
  desc "Free, open-source SSH, RDP, serial and SFTP workstation"
  homepage "https://myxterm.org/"

  livecheck do
    url :url
    strategy :github_releases
  end

  conflicts_with cask: "myxterm"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MyXterm.app"

  # Removes your saved sessions and settings: only with `brew uninstall --zap`. ~/.ssh is never touched.
  zap trash: [
    "~/Library/Application Support/MyXterm",
    "~/Library/Caches/MyXterm",
    "~/Library/Preferences/org.myxterm.MyXterm.plist",
    "~/Library/Saved Application State/org.myxterm.MyXterm.savedState",
  ]
end
