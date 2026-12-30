cask "adb-anchor" do
  version "1.1.0"
  sha256 "92374b9636596c5cd85e1a940c6b5c599a467fc5e6c31133866c222df2024e7d"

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
