cask "cue" do
  version "2.0.0"
  sha256 "cfac5fafdfcf3a20c931525a543e4b62bebd00aa41f8d3abb3fb17ccea3864dc"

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
