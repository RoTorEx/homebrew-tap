cask "teypa" do
  version "0.9.0"
  sha256 "93fc8032f9df0a003045f978ad4fa68a3d750dd1e2fdb7bda94aa0bc53108a46"

  url "https://downloads.42nd-floor.com/releases/#{version}/Teypa-#{version}.dmg"
  name "Teypa"
  desc "Local-first dual-channel call recorder, CLI, and MCP server"
  homepage "https://teypa.42nd-floor.com/"

  # Add `auto_updates true` only once the app ships a working updater (Sparkle appcast);
  # until then it would make `brew upgrade` skip new releases.
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Teypa.app"
  binary "#{appdir}/Teypa.app/Contents/MacOS/teypa"

  zap trash: [
    "~/.teypa",
    "~/Library/Caches/com.alekseystrelkov.callrecorder",
    "~/Library/Preferences/com.alekseystrelkov.callrecorder.plist",
  ]
end
