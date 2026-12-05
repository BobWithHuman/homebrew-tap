cask "withhuman" do
  version "1.0.4"
  sha256 "fafe44af0ca69df67650ad6820f375e3ad913402338f880e678a4d1892d88000"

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
