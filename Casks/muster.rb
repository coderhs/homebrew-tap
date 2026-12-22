cask "muster" do
  version "0.1.20,d2c2fbfac"
  sha256 "3ebba4c2baf677c30b68bc74bd211fced99d3a8d2b76f99354075a38efd9874b"

  url "https://github.com/coderhs/muster/releases/download/v#{version.csv.first}/Muster-#{version.csv.second}-macos-arm64.zip"
  name "Muster"
  desc "Kanban board of coding-agent terminal sessions"
  homepage "https://github.com/coderhs/muster"

  depends_on arch: :arm64
  depends_on formula: "tmux"
  depends_on macos: :monterey

  app "Muster.app"
  binary "#{appdir}/Muster.app/Contents/MacOS/muster"

  # The app is signed ad hoc, not with a Developer ID, so Gatekeeper would block it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Muster.app"]
  end

  # On upgrade the old daemon is stopped so the new one starts with the app.
  # Sessions live in tmux and survive this.
  uninstall_preflight_steps do
    terminate_process "musterd"
  end

  uninstall quit: "dev.muster.desktop"

  zap launchctl: "com.muster.daemon",
      trash:     [
        "~/Library/Application Support/Muster",
        "~/Library/Caches/dev.muster.desktop",
        "~/Library/LaunchAgents/com.muster.daemon.plist",
        "~/Library/Logs/Muster",
        "~/Library/Preferences/dev.muster.desktop.plist",
        "~/Library/WebKit/dev.muster.desktop",
      ]
end
