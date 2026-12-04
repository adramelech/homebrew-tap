cask "myxterm@rc" do
  version "0.1.0-rc.5"
  sha256 "0d3aed82fbf1a2a050ed1e48ef285406d1ce8b7ead18ede82779bccf0a6a9c98"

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
