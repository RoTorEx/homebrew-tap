cask "teypa" do
  version "0.10.0"
  sha256 "6ba6c76f20d5821d6d153ce0508556becf133f351d7c97173ae699ce91b81aa0"

  url "https://downloads.42nd-floor.com/releases/#{version}/Teypa-#{version}.dmg"
  name "Teypa"
  desc "Local-first dual-channel call recorder, CLI, and MCP server"
  homepage "https://teypa.42nd-floor.com/"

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
