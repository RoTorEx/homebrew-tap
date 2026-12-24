cask "teypa" do
  version "0.13.1"
  sha256 "8064aa49f37d265226e53245674ac3c053effd9743950de8fb7d78a17e1efbf9"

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
