cask "myxterm@rc" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.2"
  sha256 arm:   "b3c6b7a4510c0ce7434a8bd058a35dcb38afe53e6f14d5331e51fbf9ec0c3a4f",
         intel: "6e8ce1eeff5b3f7197715212ddf892c74b2cc6dd4195f79f8300a062edbcb0af"

  url "https://github.com/adramelech/MyXterm/releases/download/v#{version}/myxterm-macos-#{arch}-v#{version}.dmg"
  name "MyXterm (release candidates)"
  desc "Free, open-source SSH, RDP, serial and SFTP workstation"
  homepage "https://myxterm.org/"

  livecheck do
    url :url
    strategy :github_releases
  end

  conflicts_with cask: "myxterm"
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
