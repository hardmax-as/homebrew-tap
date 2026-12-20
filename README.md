# Hardmax AS Homebrew tap

```sh
brew trust --cask hardmax-as/tap/njunis
brew install --cask hardmax-as/tap/njunis
njunis install
```

[Njunis](https://njunis.app) measures how long AI coding agents work in each repo, on your Mac.
It needs Apple Silicon and macOS Sonoma 14.8.7 or later.

Homebrew 7 loads casks from taps outside Homebrew only after you trust them. The first line
trusts the Njunis cask alone, not everything in this tap.

`njunis install` registers the capture daemon and the agent hooks. Run `njunis uninstall` before
`brew uninstall --cask njunis` to restore your agent configuration.

The cask is updated after each Njunis release.

## Tamok Workspace

```sh
brew trust --cask hardmax-as/tap/tamok
brew install --cask hardmax-as/tap/tamok
```

[Tamok](https://tamok.dev) is a native cockpit for the coding agents running on your own machines
([source](https://github.com/hardmax-as/tamok), Apache-2.0). It needs macOS 26 or later.

The cask installs the same signed and notarized DMG as
[GitHub Releases](https://github.com/hardmax-as/tamok/releases/latest). Tamok Workspace then updates
itself through Sparkle, so `brew upgrade` is not needed to stay current.

`brew uninstall --cask tamok` removes the app and stops its bundled host. `--zap` also deletes
Workspace's settings, pairings and rosta session folder. Neither touches a standalone `tamok-host`
or `~/Library/Application Support/Tamok`.
