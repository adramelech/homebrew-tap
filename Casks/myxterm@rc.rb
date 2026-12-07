cask "myxterm@rc" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.1"
  sha256 arm:   "c8f31f2e432822e76a9b3945d698c0a7d488361df69f611eec0e3e823aa3e2ea",
         intel: "b5738411db863cda70cbc6c27ed9697a9b87c47510e916a7f76960d569843a03"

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
