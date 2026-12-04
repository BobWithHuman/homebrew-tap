cask "withhuman" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.0.3"
  sha256 arm: "8b082910cfde58dc4c6d68a31fe96429bf92b6b7ad77b6f7ab8f3f2b364756b2", intel: "59fd02ca61509f56d73a7884c070a483e64d96ec51d4cf19e969187cafd427d6"

  url "https://github.com/BobWithHuman/withhuman-core/releases/download/v#{version}/WithHuman-Personal_#{version}_#{arch}.dmg"
  name "WithHuman"
  desc "Stops the tool calls an AI coding agent makes that you never asked for"
  homepage "https://withhuman.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :big_sur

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
