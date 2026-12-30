cask "lumibar" do
  version "1.1.0"
  sha256 "95ba41da5c068a7b0ddfbf4be09333d7bfa766a153b1789286704d9ed6b2e672"

  url "https://github.com/pikecode/LumiBar/releases/download/v#{version}/LumiBar-#{version}-universal.dmg"
  name "LumiBar"
  desc "Native macOS menu bar icon manager and notch-adaptive floating bar"
  homepage "https://github.com/pikecode/LumiBar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "LumiBar.app"

  zap trash: [
    "~/Library/Preferences/com.pikecode.LumiBar.plist",
  ]

  caveats <<~EOS
    If macOS Gatekeeper blocks the app (ad-hoc signed), install with:
      brew install --cask --no-quarantine pikecode/tap/lumibar
  EOS
end
