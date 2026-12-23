cask "teypa" do
  version "0.13.0"
  sha256 "c69bc9c3687a6bc53848106fe56e4a56be1b7bef2775c80aecb8128095da894b"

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
