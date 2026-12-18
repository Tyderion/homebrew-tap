cask "konnectmac" do
  version "2.7-tyderion.4"
  sha256 "a08d47960a013cceb36973d1c504e08b3e2b9cd65f80797653ffeb30e3a41c27"

  url "https://github.com/Tyderion/KonnectMac/releases/download/v#{version}/KonnectMac.zip"
  name "KonnectMac"
  desc "KDE Connect client (Tyderion fork)"
  homepage "https://github.com/Tyderion/KonnectMac"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+-tyderion\.\d+)$/i)
    strategy :github_releases
  end

  depends_on macos: :sonoma

  app "KonnectMac.app"

  # The build is signed with the fork's self-signed certificate but not notarized, so Gatekeeper
  # would block the quarantined download on first open.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/KonnectMac.app"],
        writable_paths: ["KonnectMac.app"],
        writable_base:  :appdir
  end

  # A clean quit exits 0, which the app's LaunchAgent (KeepAlive SuccessfulExit=false) does not
  # restart. The agent itself stays, so the upgraded app starts again at the next login.
  uninstall quit: "com.konnectmac.app"

  zap launchctl: "com.konnectmac.app",
      trash:     [
        "~/Library/Application Support/KonnectMac",
        "~/Library/Preferences/com.konnectmac.app.plist",
      ]
end
