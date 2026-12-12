cask "skillpass-space" do
  arch arm: "AppleSilicon", intel: "Intel"

  version :latest
  sha256 :no_check

  url "https://github.com/superskiller/skillpass-space/releases/latest/download/SkillPass-Space-macOS-#{arch}.dmg",
      verified: "github.com/superskiller/skillpass-space/"
  name "SkillPass Space"
  desc "Universal file manager, encrypted P2P sync, EditPass IDE, ProjectPass & Vault"
  homepage "https://skillpass.space/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "SkillPass Space.app"

  uninstall quit:      "space.skillpass.desktop",
            launchctl: "space.skillpass.desktop",
            delete:    "~/Library/LaunchAgents/space.skillpass.desktop.plist"

  zap trash: [
    "~/Library/Application Support/space.skillpass.desktop",
    "~/Library/Caches/space.skillpass.desktop",
    "~/Library/Preferences/space.skillpass.desktop.plist",
    "~/Library/WebKit/space.skillpass.desktop",
  ]
end
