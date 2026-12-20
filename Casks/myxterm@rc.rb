cask "myxterm@rc" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.5"
  sha256 arm:   "7b4113586bc412a4aa9a139a88d2233b3a4c4822b3b207a11173e6c6a9c48a87",
         intel: "354948b6a2daecd90b1fd45451a6d9bf74110fcc1c98efc6b3f0ce1879c92bb0"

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
