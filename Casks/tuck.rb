cask "tuck" do
  version "0.3.6"
  sha256 "85f16439a5d9d275868a5836dd7f50187f7928e1a043216139ef77014a126f1d"

  url "https://github.com/pocketlake/tuck/releases/download/v#{version}/Tuck-#{version}-macos-arm64.dmg"
  name "Tuck"
  desc "Minimalist menu bar manager, screenshot pin, keep-awake, and mouse toolbox"
  homepage "https://github.com/pocketlake/tuck"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Tuck.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Tuck.app"],
                   sudo: false
  end

  zap trash: [
    "~/.config/tuck",
    "~/Library/Application Support/Tuck",
    "~/Library/Caches/dev.pocketlake.tuck",
    "~/Library/Preferences/dev.pocketlake.tuck.plist",
  ]
end
