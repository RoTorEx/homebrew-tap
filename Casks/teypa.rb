cask "teypa" do
  version "0.12.0"
  sha256 "b0d6fc973180c59bc3b521492f12dcda9dedaa1792ab14a00021c8f8fbab3fe5"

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
