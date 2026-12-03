cask "withhuman" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.0.1"
  sha256 arm: "194c47cb48f6f4348ef20214a602a83960ece3210802df87ea05c826f9e00a8c", intel: "122945c74e2663d81833ca8a8eadd44098ddd41f3766bdfe40b115ab0019ef58"

  url "https://github.com/BobWithHuman/withhuman-core/releases/download/v#{version}/WithHuman-Personal_#{version}_#{arch}.dmg",
      verified: "github.com/BobWithHuman/withhuman-core/"
  name "WithHuman"
  desc "Stops the tool calls an AI coding agent makes that you never asked for"
  homepage "https://bobwithhuman.github.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "WithHuman Personal.app"

  uninstall launchctl: "dev.withhuman.engine",
            quit:      "dev.withhuman.personal"

  zap trash: [
    "~/Library/Application Support/WithHuman",
    "~/Library/Application Support/dev.withhuman.personal",
    "~/Library/LaunchAgents/dev.withhuman.engine.plist",
    "~/Library/Preferences/dev.withhuman.personal.plist",
  ]
end
