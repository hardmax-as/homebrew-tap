# frozen_string_literal: true

cask "tamok" do
  version "0.3.4"
  sha256 "f08bca530d8d90eb029dfb28a96ebc7f18fc29787c1f7bc5472dbe3a0fca01c6"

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
  depends_on macos: ">= :tahoe"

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
