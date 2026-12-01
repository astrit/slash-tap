# Slash for Mac. Install it with:
#
#   brew tap astrit/tap https://github.com/astrit/slash-tap
#   brew install --cask astrit/tap/slash
#
# Slash's release script writes `version` and `sha256` on every release and
# copies this file to the tap as Casks/slash.rb. Change anything else in
# Slash's own repo, not in the tap, or the next release puts the old file back.
cask "slash" do
  version "1.5.1"
  sha256 "171f471fb0e1340be4d983f939c703c7bf918515c46365a4ed590ffff20d795c"

  url "https://github.com/astrit/slash-releases/releases/download/mac-v#{version}/Slash-#{version}.dmg"
  name "Slash"
  desc "Launcher with notes, tasks, clipboard history, a browser and AI"
  homepage "https://slash.tools/"

  # The feed Slash's own updater reads. It stays open while the site is locked.
  livecheck do
    url "https://slash.tools/update/appcast.json"
    strategy :json do |json|
      json.dig("latest", "version")
    end
  end

  # Slash updates itself in place, so Homebrew leaves upgrades to it.
  auto_updates true
  depends_on arch: :arm64
  # The app needs macOS 26.3 (MACOSX_DEPLOYMENT_TARGET). Homebrew's floor
  # can only name a major version, so 26.0 to 26.2 pass this check.
  depends_on macos: :tahoe

  app "Slash.app"
  # Homebrew links this into /opt/homebrew/bin. Settings ▸ Extensions ▸ Shell
  # can also link it at /usr/local/bin/slash. Both point at the same file.
  binary "#{appdir}/Slash.app/Contents/Helpers/slash"

  uninstall quit: "trekend.Slash"

  # Left alone on purpose:
  # - a data folder the person chose in Settings (iCloud Drive, Dropbox, a
  #   Git repository), since it's theirs and can be shared with other Macs.
  # - ~/.cache/huggingface, where the local AI models download. Other apps
  #   share that cache.
  # - /usr/local/bin/slash, which may be another tool's file.
  zap trash: [
    "/Applications/Slash",
    "~/Applications/Slash",
    "~/Library/Application Support/Slash Stage",
    "~/Library/Application Support/Slash",
    "~/Library/Caches/trekend.Slash",
    "~/Library/Caches/trekend.Slash.app.*",
    "~/Library/HTTPStorages/trekend.Slash",
    "~/Library/HTTPStorages/trekend.Slash.*",
    "~/Library/Preferences/trekend.Slash.app.*.plist",
    "~/Library/Preferences/trekend.Slash.plist",
    "~/Library/WebKit/trekend.Slash",
    "~/Library/WebKit/trekend.Slash.app.*",
  ]
end
