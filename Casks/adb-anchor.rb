cask "adb-anchor" do
  version "2.0.0"
  sha256 "dcc88ad20c5267b3d2657633c311683575dde6440ce85dbace23a005f038e36f"

  url "https://github.com/LuqmanAsim/adb-anchor/releases/download/v#{version}/ADB-Anchor-macOS.zip",
      verified: "github.com/LuqmanAsim/adb-anchor/"
  name "ADB Anchor"
  desc "Keeps Android phones connected to ADB over USB and Wi-Fi"
  homepage "https://github.com/LuqmanAsim/adb-anchor"

  depends_on formula: "node"

  app "ADB Anchor.app"

  zap trash: [
    "~/Library/Application Support/ADB Anchor",
    "~/Library/Logs/ADBAnchor.log",
    "~/Library/LaunchAgents/local.adbanchor.app.plist",
    "~/Library/Saved Application State/local.adbanchor.app.savedState",
  ]
end