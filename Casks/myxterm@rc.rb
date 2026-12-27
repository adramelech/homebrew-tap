cask "myxterm@rc" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.0"
  sha256 arm:   "fd2370c7dc24152caf72f385306a9245096d35d06e201d652dc91ce4d76fa2a8",
         intel: "f19cbeccbe516f42cf7dd5bc48a2b5b3c6bf0ae36808305b4426a371f58db868"

  url "https://github.com/adramelech/MyXterm/releases/download/v#{version}/myxterm-macos-#{arch}-v#{version}.dmg"
  name "MyXterm (release candidates)"
  desc "Free, open-source SSH, RDP, VNC, serial and SFTP workstation"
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
