cask "tuck" do
  version "0.3.1"
  sha256 "9c1acc203615a47cfa91ec8573262cc840eb7ec9826bb32562d38279bb090c96"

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
