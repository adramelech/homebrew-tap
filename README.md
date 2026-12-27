# MyXterm Homebrew tap

[MyXterm](https://myxterm.org) is a free, open-source workstation for SSH, RDP, VNC, SFTP, FTP, S3, serial ports and tunnels on macOS, Windows and Linux.

## Install (macOS 13 or later; Apple silicon, and Intel for releases that have an Intel package)

```bash
brew install --cask adramelech/tap/myxterm
```

Release candidates (for testers):

```bash
brew install --cask adramelech/tap/myxterm@rc
```

Upgrade with `brew upgrade --cask`. Remove with `brew uninstall --cask myxterm`; add `--zap` to also delete your saved
sessions and settings (`~/.ssh` is never touched).

The MyXterm app is signed with a Developer ID and notarized by Apple. Each cask pins the SHA-256 of the DMG (one per architecture once a release has an Intel DMG, picked by Homebrew for your Mac) from the
[GitHub release](https://github.com/adramelech/MyXterm/releases), and the hash is checked against the release's `SHA256SUMS`.

## How it updates

`.github/workflows/update-casks.yml` reads the public MyXterm releases a few times a day and rewrites the casks:
`myxterm` follows the newest stable `vX.Y.Z` release, `myxterm@rc` the newest release including release candidates.
Test builds named `preview-…` are never published here. A cask appears once its first matching release exists.

Problems with the app: [MyXterm issues](https://github.com/adramelech/MyXterm/issues). License: Apache-2.0.
