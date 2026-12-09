cask "spacebutler" do
  version "0.1.4"
  sha256 "5bda364660085730922750bdc297db21a17a97b3256e9bc718d77dbf80e75f1c"

  url "https://dl.medialantern.com/spacebutler/releases/#{version}/SpaceButler-#{version}-universal.dmg"
  name "SpaceButler"
  desc "Disk space watcher that clears developer caches and build leftovers"
  homepage "https://www.medialantern.com/desktop-apps/spacebutler/"

  livecheck do
    url "https://dl.medialantern.com/spacebutler/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :sequoia

  app "SpaceButler.app"

  uninstall launchctl: "SpaceButler",
            quit:      "com.medialantern.spacebutler"

  zap trash: [
    "~/Library/Application Support/com.medialantern.spacebutler",
    "~/Library/Caches/com.medialantern.spacebutler",
    "~/Library/WebKit/com.medialantern.spacebutler",
  ]
end
