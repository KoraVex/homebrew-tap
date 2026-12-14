cask "clicla" do
  version "1.8.0"
  sha256 "cfc0ef134bcd8ba1b4a447695ea1a9ddafdd9754c474ed24dd990a382e9f38a1"

  url "https://github.com/KoraVex/CliCla/releases/download/v#{version}/CliCla-#{version}.zip"
  name "CliCla"
  desc "Native macOS AI disk auditor & safe cleaner (Swift 6 + SwiftUI)"
  homepage "https://github.com/KoraVex/CliCla"

  depends_on macos: ">= :sonoma"

  app "CliCla.app"

  zap trash: [
    "~/Library/Application Support/CliCla",
    "~/Library/Logs/CliCla",
    "~/Library/Preferences/com.clicla.app.plist",
  ]
end
