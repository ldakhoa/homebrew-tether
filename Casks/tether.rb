cask "tether" do
  version "0.5.1"
  sha256 "ebacb0ccfd12f28254aaa7fd7ef7584139c78ce790dd20d25599ff366c5bf66e"

  url "https://github.com/ldakhoa/tether/releases/download/v#{version}/Tether-#{version}.dmg"
  name "Tether"
  desc "Mirror and control simulators, emulators and devices, for you and coding agents"
  homepage "https://github.com/ldakhoa/tether"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Tether.app"

  zap trash: [
    "~/Library/Application Support/dev.tether.Tether",
    "~/Library/Application Support/Tether",
    "~/Library/Caches/dev.tether.Tether",
    "~/Library/HTTPStorages/dev.tether.Tether",
    "~/Library/Logs/Tether",
    "~/Library/Preferences/dev.tether.Tether.plist",
    "~/Library/Saved Application State/dev.tether.Tether.savedState",
  ]

  caveats <<~EOS
    The app carries its own `tether` command. To put it on your PATH, open Tether and use
    Settings > Agents > Command-Line Tool, which links it from ~/.local/bin. The `tether`
    formula in this tap installs the same command without the app.
  EOS
end
