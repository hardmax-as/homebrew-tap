# frozen_string_literal: true

cask "tamok" do
  version "0.3.5"
  sha256 "95e67aeeca353b7924607501542aaa487f2fe91ee27783d64f0a685f8014aa7e"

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
