cask "barmeter" do
  version "1.5.1"
  sha256 "f05edd8bed11cc703b136270bdec44520a9ac33354d304bf48c1acfcd1d0dd18"

  url "https://barmeter.app/download/Barmeter-#{version}.zip"
  name "Barmeter"
  desc "System monitor for the menu bar"
  homepage "https://barmeter.app/"

  livecheck do
    skip "No public version feed"
  end

  depends_on macos: :sonoma

  app "Barmeter.app"
  binary "#{appdir}/Barmeter.app/Contents/Helpers/barmeter"

  uninstall quit: "app.barmeter.Barmeter"

  zap trash: [
    "~/Library/Containers/app.barmeter.Barmeter",
    "~/Library/Containers/app.barmeter.Barmeter.Widgets",
    "~/Library/Group Containers/4S85AQVNXV.app.barmeter",
  ]
end
