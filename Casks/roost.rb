cask "roost" do
  version "1.6.0"
  sha256 "4d4ea966d746baf6043e14fbd2f320e89ab6bffee63a41a232819521edc17d21"

  url "https://github.com/letoan1/notch-app/releases/download/v#{version}/Roost-#{version}.dmg"
  name "Roost"
  desc "Turns the MacBook notch into a home for music, calendar, files and Claude Code"
  homepage "https://roost-flame.vercel.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Roost updates itself through Sparkle after the first install.
  auto_updates true
  depends_on macos: :sonoma

  app "Roost.app"
  binary "#{appdir}/Roost.app/Contents/MacOS/roost-hook", target: "roost"

  # Roost is not notarized: clear the quarantine flag so the first launch is not blocked by Gatekeeper.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Roost.app"],
        writable_paths: ["Roost.app"],
        writable_base:  :appdir
  end

  uninstall quit: "io.github.letoan1.roost"

  zap trash: [
    "~/Library/Application Support/Roost",
    "~/Library/Caches/io.github.letoan1.roost",
    "~/Library/HTTPStorages/io.github.letoan1.roost",
    "~/Library/HTTPStorages/io.github.letoan1.roost.binarycookies",
    "~/Library/Preferences/io.github.letoan1.roost.plist",
  ]
end
