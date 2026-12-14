cask "myxterm@rc" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.3"
  sha256 arm:   "3608ca98782c084ceab865a90af7ea4b7faf5d609a4598d04b2dfd89833a48d7",
         intel: "4112742305d6e2f106c691538e824a64f673e2a506e91a1fdf0020103ac3117f"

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
