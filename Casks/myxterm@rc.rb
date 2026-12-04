cask "myxterm@rc" do
  version "0.1.0-rc.3"
  sha256 "ffb3c32e4e73620962b880d1ca1bca6f295426d00e9e7a74f79388dce72d4bdf"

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
