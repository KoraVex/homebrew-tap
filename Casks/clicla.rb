cask "clicla" do
  version "1.16.0"
  sha256 "d905cfe2e5bdc4ee6e2322e8a6f88cfc3f5b7fd9b3505edc4ddd7aebf90a1f48"

  url "https://github.com/KoraVex/CliCla/releases/download/v#{version}/CliCla-#{version}.zip"
  name "CliCla"
  desc "Native macOS AI disk auditor & safe cleaner (Swift 6 + SwiftUI)"
  homepage "https://github.com/KoraVex/CliCla"

  depends_on macos: :sonoma

  app "CliCla.app"

  zap trash: [
    "~/Library/Application Support/CliCla",
    "~/Library/Logs/CliCla",
    "~/Library/Preferences/com.clicla.app.plist",
  ]
end