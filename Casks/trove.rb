cask "trove" do
  version "0.4.3"
  sha256 "76dd586522915c60bf295f8348f80e835e17cab5d3b264a884d456950b4330b9"

  url "https://github.com/somus/trove/releases/download/v#{version}/Trove-macos-arm64.dmg"
  name "Trove"
  desc "Private search over every file you own, on your own devices"
  homepage "https://github.com/somus/trove"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Trove.app"
  binary "#{appdir}/Trove.app/Contents/MacOS/trove"

  # Homebrew runs these on an upgrade too, so the login agent is left for zap: removing it here would turn off
  # start at login each time.
  uninstall quit:   "dev.trove.desktop",
            script: {
              executable:   "#{appdir}/Trove.app/Contents/MacOS/trove",
              args:         ["stop"],
              must_succeed: false,
              sudo:         false,
            }

  zap launchctl: "dev.trove.desktop",
      trash:     "~/Library/Application Support/Trove"
end
