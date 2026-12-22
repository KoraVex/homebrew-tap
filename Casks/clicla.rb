cask "clicla" do
  version "1.16.2"
  sha256 "f4b7cb25f73dbc4d050a568c56db986be0190ae703b54ee99098a56a61648b0c"

  url "https://github.com/KoraVex/CliCla/releases/download/v#{version}/CliCla-#{version}.zip"
  name "CliCla"
  desc "Disk auditor and safe cleaner"
  homepage "https://github.com/KoraVex/CliCla"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "CliCla.app"

  zap trash: [
    "~/Library/Application Support/CliCla",
    "~/Library/Logs/CliCla",
    "~/Library/Preferences/com.clicla.app.plist",
  ]

  caveats <<~EOS
    CliCla is not notarized by Apple yet, so macOS blocks the first launch.
    Open CliCla once, then go to System Settings > Privacy & Security
    and choose "Open Anyway".
  EOS
end
