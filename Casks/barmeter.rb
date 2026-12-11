cask "barmeter" do
  version "1.5.2"
  sha256 "ec9936aabd8c8e1120a1a1c967370d1c7d4381e84fb4c126ebcb45eb492d0f7d"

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

  # macOS keeps drawing desktop widgets from the replaced app's extension and shows them empty
  # until Notification Center restarts. It restarts on its own in a second.
  postflight_steps do
    terminate_process "NotificationCenter",
                      notices: ["Restarting Notification Center so Barmeter's desktop widgets load the new version"]
  end

  uninstall quit: "app.barmeter.Barmeter"

  zap trash: [
    "~/Library/Containers/app.barmeter.Barmeter",
    "~/Library/Containers/app.barmeter.Barmeter.Widgets",
    "~/Library/Group Containers/4S85AQVNXV.app.barmeter",
  ]
end
