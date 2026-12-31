cask "cue" do
  version "2.0.2"
  sha256 "8d200c1778e59f58afe730bea4186a11f176aed7b134ad2c1dd43f0f082ce85b"

  url "https://github.com/pocketlake/cue/releases/download/v#{version}/Cue-#{version}-macos-arm64.dmg"
  name "Cue"
  desc "On-device Fn voice-intent engine and optical cursor magnifier"
  homepage "https://github.com/pocketlake/cue"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Cue.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Cue.app"],
                   sudo: false
  end

  zap trash: [
    "~/.config/cue",
    "~/Library/Application Support/Cue",
    "~/Library/Caches/io.pocketlake.cue",
    "~/Library/LaunchAgents/io.pocketlake.cue.plist",
    "~/Library/Preferences/io.pocketlake.cue.plist",
  ]
end
