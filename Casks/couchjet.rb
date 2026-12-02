cask "couchjet" do
  version :latest
  sha256 :no_check

  url "https://github.com/thevrus/couchjet/releases/latest/download/Couchjet-mac.zip",
      verified: "github.com/thevrus/couchjet/"
  name "Couchjet"
  desc "Play your PS5 over the network"
  homepage "https://couchjet.app/"

  auto_updates true
  depends_on macos: :tahoe

  app "Couchjet.app"

  zap trash: [
    "~/Library/Application Scripts/dev.couchjet.app.widget",
    "~/Library/Caches/dev.couchjet.app",
    "~/Library/Containers/dev.couchjet.app.widget",
    "~/Library/HTTPStorages/dev.couchjet.app",
    "~/Library/Preferences/dev.couchjet.app.plist",
  ]

  caveats <<~EOS
    Couchjet is not notarized by Apple yet, so macOS blocks the first launch.
    Open System Settings > Privacy & Security and click Open Anyway.
  EOS
end
