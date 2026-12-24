cask "puertito" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "e9846e647c568816f56b8d61dffd9e52722231a6584629a0d13c1a981d6d7529",
         intel: "54e4f39c56f59a6daddf4c2bbb71bf175e928f8e844d1dd1966b19fb14e6a5e2"

  url "https://github.com/Blancochuy/puertito/releases/download/v#{version}/puertito_#{version}_#{arch}.dmg"
  name "puertito"
  desc "Menu bar app that lists local dev servers by port and project"
  homepage "https://github.com/Blancochuy/puertito"

  depends_on :macos

  app "puertito.app"

  uninstall quit: "dev.blancochuy.puertito"

  zap trash: [
    "~/Library/Caches/dev.blancochuy.puertito",
    "~/Library/LaunchAgents/puertito.plist",
    "~/Library/WebKit/dev.blancochuy.puertito",
  ]

  caveats <<~EOS
    puertito is not notarized. The first time you open it, macOS will block it:
    go to System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
