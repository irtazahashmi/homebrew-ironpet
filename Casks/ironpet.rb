cask "ironpet" do
  version "0.1.12"
  sha256 "388ce385329e8f832f79f4f094c10acf5c6495e9e4a7d72648e2cb7760c3d05f"

  url "https://github.com/irtazahashmi/ironpet/releases/download/v#{version}/IronPet-#{version}.dmg"
  name "IronPet"
  desc "Desktop pet that watches your coding agents"
  homepage "https://github.com/irtazahashmi/ironpet"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "IronPet.app"

  # Quit first, then remove only ironpet's hooks and login item. The app's own --uninstall knows which
  # hook entries are its own; the app is still on disk when this runs.
  uninstall quit:   "dev.ironpet.app",
            script: {
              executable:   "#{appdir}/IronPet.app/Contents/MacOS/IronPet",
              args:         ["--uninstall"],
              must_succeed: false,
            }

  # Leaves ~/.ironpet (chats, notes, settings) and the Keychain items alone: they are the user's data.
  zap trash: [
    "~/.ironpet/bin",
    "~/.ironpet/port",
    "~/Library/Application Support/IronPet",
    "~/Library/Preferences/dev.ironpet.app.plist",
    "~/Library/Saved Application State/dev.ironpet.app.savedState",
  ]
end
