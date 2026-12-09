cask "muster" do
  version "0.1.17,fe297d495"
  sha256 "0e97a573acf259e58077ccf5c4f585595c6c9578ec3cb2698485a235bd5f966a"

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
