cask "myxterm@rc" do
  version "0.1.0"
  sha256 "9a122555f6de993aee65a6d0401542c3e3a6a79474e5aa17e2a3e9442094aeaa"

  url "https://github.com/adramelech/MyXterm/releases/download/v#{version}/myxterm-macos-arm64-v#{version}.dmg"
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
