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
