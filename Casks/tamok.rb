# frozen_string_literal: true

cask "tamok" do
  version "0.3.8"
  sha256 "5c61b53675f0d35ff925148cbfd01d2f80e652ab173dd0056678f524aab68c88"

  url "https://github.com/hardmax-as/tamok/releases/download/v#{version}/Tamok-Workspace-#{version}.dmg",
      verified: "github.com/hardmax-as/tamok/"
  name "Tamok Workspace"
  desc "Native cockpit for the coding agents running on your own machines"
  homepage "https://tamok.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Tamok Workspace.app"

  uninstall launchctl: "com.hardmax.tamok.workspace.host-agent",
            quit:      "com.hardmax.tamok.workspace"

  zap trash: [
    "~/Library/Application Support/com.hardmax.tamok.workspace",
    "~/Library/Caches/com.hardmax.tamok.workspace",
    "~/Library/HTTPStorages/com.hardmax.tamok.workspace",
    "~/Library/Preferences/com.hardmax.tamok.workspace.plist",
    "~/Library/Saved Application State/com.hardmax.tamok.workspace.savedState",
  ]
end
