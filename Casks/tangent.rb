cask "tangent" do
  version "0.6.0"
  sha256 "8df17d040e66ea738c5e861c9062a3b8b137754eb4c4e45edc13cef4b6c00974"

  url "https://github.com/EthanBlackburn/tangent/releases/download/v#{version}/Tangent.dmg"
  name "Tangent"
  desc "Flags break-ins by having a language model read what programs run and open"
  homepage "https://github.com/EthanBlackburn/tangent"

  depends_on macos: :sonoma

  app "Tangent.app"
  binary "#{appdir}/Tangent.app/Contents/MacOS/tangent"

  # Tangent's three background jobs are stopped before the app is removed,
  # the sensor's with sudo, since it runs as root. Homebrew does it and not
  # the app: a command the cask runs is sandboxed, and from in there the app
  # cannot reach macOS's login items, so it finds no jobs to take back.
  uninstall launchctl: [
              "com.ethanblackburn.tangent.sensor.daemon",
              "com.ethanblackburn.tangent.sensor.menubar",
              "com.ethanblackburn.tangent.sensor.watch",
            ],
            quit:      "com.ethanblackburn.tangent.sensor"

  zap trash: [
    "~/.cache/tangent",
    "~/.local/share/tangent",
  ]
end
