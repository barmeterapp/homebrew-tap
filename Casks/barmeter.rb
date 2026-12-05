cask "barmeter" do
  version "1.4.0"
  sha256 "a85dbcf70e9910b22d5ff9d6052eec7721adbacf978a19841e0676bd2836180e"

  url "https://barmeter.app/download/Barmeter-#{version}.zip"
  name "Barmeter"
  desc "System monitor for the menu bar"
  homepage "https://barmeter.app/"

  livecheck do
    skip "No public version feed"
  end

  depends_on macos: :sonoma

  app "Barmeter.app"

  uninstall quit: "app.barmeter.Barmeter"

  zap trash: [
    "~/Library/Containers/app.barmeter.Barmeter",
    "~/Library/Containers/app.barmeter.Barmeter.Widgets",
    "~/Library/Group Containers/4S85AQVNXV.app.barmeter",
  ]
end
