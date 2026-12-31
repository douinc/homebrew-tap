cask "deck" do
  version "2.5.1"
  sha256 "dd047cdcbf4741444860d21e7f0047a262fff29b4cda40d10ed3dd1c3dc105b5"

  url "https://github.com/douinc/deck/releases/download/v#{version}/Deck-#{version}.dmg"
  name "Deck"
  desc "Presentation remote control - Mac receiver for iOS Deck app"
  homepage "https://github.com/douinc/deck"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Deck.app"

  postflight do
    # Open Accessibility privacy pane so user can grant permission
    system_command "/usr/bin/open",
                   args: ["x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Preferences/com.dou.clicker-mac.plist",
    "~/Library/Application Support/Deck",
  ]
end
