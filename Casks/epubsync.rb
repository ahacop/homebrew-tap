cask "epubsync" do
  version "0.1.12"
  sha256 "8b9629d31a56b7e9ef501a79eaa0b55bb8a4ce69fdd2906918ecc746873adbf9"

  url "https://github.com/ahacop/epubsync/releases/download/v#{version}/EpubSync.app.zip"
  name "EpubSync"
  desc "Manage a KEPUB library and sync it to a Kobo"
  homepage "https://github.com/ahacop/epubsync"

  livecheck do
    url "https://github.com/ahacop/epubsync/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "EpubSync.app"
  binary "#{appdir}/EpubSync.app/Contents/MacOS/epubsync"

  zap trash: [
    "~/Library/Application Support/epubsync",
    "~/Library/Caches/com.ahacop.epubsync",
    "~/Library/Preferences/com.ahacop.epubsync.plist",
  ]
end
