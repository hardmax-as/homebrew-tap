# frozen_string_literal: true

cask "njunis" do
  version "1.5.0"
  sha256 "eb4b322092c4860b1979540afab189edc713b1477d56a369b13abba637f1e9c8"

  url "https://releases.njunis.app/v#{version}/stable-macos-arm64-Njunis.dmg"
  name "Njunis"
  desc "Track AI coding-agent work time"
  homepage "https://njunis.app/"

  livecheck do
    url "https://releases.njunis.app/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Njunis.app"
  binary "#{appdir}/Njunis.app/Contents/MacOS/njunis"

  uninstall launchctl: "no.hardmax.njunis.daemon",
            quit:      "no.hardmax.njunis"

  # Homebrew allows one zap stanza, so the Keychain cleanup is a single script.
  # The agentclock-* items are pre-rename state, read and replaced but never written.
  zap script: {
        executable:   "/bin/sh",
        args:         [
          "-c",
          "for item in toggl cloud-token vault-key device-key; do " \
          "/usr/bin/security delete-generic-password -s njunis-$item -a njunis; " \
          "/usr/bin/security delete-generic-password -s agentclock-$item -a agentclock; " \
          "done >/dev/null 2>&1; exit 0",
        ],
        must_succeed: false,
      },
      trash:  [
        "~/.njunis",
        "~/Library/Application Support/no.hardmax.njunis",
        "~/Library/Caches/no.hardmax.njunis",
        "~/Library/LaunchAgents/no.hardmax.njunis.daemon.plist",
        "~/Library/Logs/no.hardmax.njunis",
        "~/Library/WebKit/no.hardmax.njunis",
      ]

  caveats <<~EOS
    Run `njunis install` after installing or upgrading to register the capture daemon.
    Run `njunis uninstall` before removing the cask to restore your agent hooks.
    In-app updates update the GUI; upgrade this cask to update the capture daemon.
    Uninstall preserves captured time. `brew uninstall --zap njunis` deletes it
    and the local cloud keys. Keep your recovery code before using --zap.
  EOS
end
