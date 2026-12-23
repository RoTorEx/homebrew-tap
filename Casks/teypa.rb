cask "teypa" do
  version "0.12.6"
  sha256 "224b5d10401feca3ff80798dd753fec65dbf434389322e630167a2c45d4f5836"

  url "https://downloads.teypa.com/releases/#{version}/Teypa-#{version}.dmg"
  name "Teypa"
  desc "Records both sides of calls and transcribes them locally with your model"
  homepage "https://teypa.com/"

  # Bulk upgrades normally skip this cask. Users can update in the app or explicitly through Homebrew.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Teypa.app"
  binary "#{appdir}/Teypa.app/Contents/MacOS/teypa"

  zap trash: [
    "~/.teypa",
    "~/Library/Caches/com.alekseystrelkov.callrecorder",
    "~/Library/Preferences/com.alekseystrelkov.callrecorder.plist",
  ]
end
