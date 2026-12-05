cask "barmeter" do
  version "1.3.0"
  sha256 "3327af5e3d4288d1b6895247e8c8ba28962212d3c1501238015a951896c0aaed"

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
