cask "lumibar" do
  version "1.0.0"
  sha256 "e1a90117c2c0c3ae914b0e203e15e6d7bb85338730971023ab2b21c7be7ad0fe"

  url "https://github.com/pikecode/LumiBar/releases/download/v#{version}/LumiBar-#{version}-universal.dmg"
  name "LumiBar"
  desc "Native macOS menu bar icon manager and notch-adaptive floating bar"
  homepage "https://github.com/pikecode/LumiBar"

  depends_on macos: ">= :sonoma"

  app "LumiBar.app"

  zap trash: [
    "~/Library/Preferences/com.pikecode.LumiBar.plist",
  ]
end
