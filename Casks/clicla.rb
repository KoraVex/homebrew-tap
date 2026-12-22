cask "clicla" do
  version "1.16.1"
  sha256 "68cb7bdb201b4aad4b437fd6f02ef9911b3ac3f0cb21334b010f05d132734d89"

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
