cask "withhuman" do
  version "1.0.11"
  sha256 "3f08eff4a566c11dfe1c9064d8af3cd4b4698509e491cd994e4e67ea60faa32d"

  url "https://github.com/BobWithHuman/withhuman-core/releases/download/v#{version}/WithHuman-Personal-AppleSilicon.dmg"
  name "WithHuman"
  desc "Stops the tool calls an AI coding agent makes that you never asked for"
  homepage "https://withhuman.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "WithHuman.app"

  uninstall launchctl: "dev.withhuman.engine",
            quit:      "dev.withhuman.personal"

  zap trash: [
    "~/Library/Application Support/WithHuman",
    "~/Library/Application Support/dev.withhuman.personal",
    "~/Library/LaunchAgents/dev.withhuman.engine.plist",
    "~/Library/Preferences/dev.withhuman.personal.plist",
  ]
end
