cask "edgedock" do
  version "1.1"
  sha256 "9f51b62efc7b94a8ea0fe042d4c9c8d163ede9c38cade1c7e69e64ba01aa37c1"

  url "https://github.com/MacSolutionNerd/EdgeDock/releases/download/v#{version}/EdgeDock.zip"
  name "EdgeDock"
  desc "Copy of the side Dock for the screens the real Dock doesn't reach"
  homepage "https://macsolutionnerd.github.io/EdgeDock/"

  depends_on macos: :ventura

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
