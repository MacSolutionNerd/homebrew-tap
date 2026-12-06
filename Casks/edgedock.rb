cask "edgedock" do
  version "1.0"
  sha256 "5e92162ca2d8250cd83c802015d7e9e4c6c491949a37cbe8b70ed825f82337a1"

  url "https://github.com/MacSolutionNerd/EdgeDock/releases/download/v#{version}/EdgeDock.zip"
  name "EdgeDock"
  desc "Copy of the side Dock for the screens the real Dock doesn't reach"
  homepage "https://macsolutionnerd.github.io/EdgeDock/"

  depends_on macos: ">= :ventura"

  app "EdgeDock.app"

  uninstall quit: "io.github.dogaceroglu.edgedock"

  zap trash: [
    "~/Library/Caches/io.github.dogaceroglu.edgedock",
    "~/Library/Preferences/io.github.dogaceroglu.edgedock.plist",
  ]

  caveats <<~EOS
    EdgeDock is free and not notarized by Apple. The first time you open it, macOS asks
    you to allow it: on macOS 15 or later, open System Settings → Privacy & Security and
    click "Open Anyway"; on macOS 13–14, right-click EdgeDock in Applications and choose Open.
  EOS
end
