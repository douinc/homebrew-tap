cask "deck" do
  version "2.3.3"
  sha256 "c751f8e312f4e12f761d42c1010a8903fd6a168c9ba64328e2b4147370912da3"

  url "https://github.com/douinc/deck/releases/download/v#{version}/Deck-#{version}.dmg"
  name "Deck"
  desc "Presentation remote control - Mac receiver for iOS Deck app"
  homepage "https://github.com/douinc/deck"

  livecheck do
    url :url
    strategy :github_latest
  end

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
