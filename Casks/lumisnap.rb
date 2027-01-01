cask "lumisnap" do
  version "1.0.1"
  sha256 "9143faee260fb52e3f6a66ca086c7a6db94410e3675a614fdbe9b37f330065e6"

  url "https://github.com/pikecode/LumiSnap/releases/download/v#{version}/LumiSnap-#{version}-universal.dmg"
  name "LumiSnap"
  desc "Window snapping and workspace layouts"
  homepage "https://github.com/pikecode/LumiSnap"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "LumiSnap.app"

  zap trash: "~/Library/Preferences/com.pikecode.LumiSnap.plist"

  caveats <<~EOS
    Grant LumiSnap Accessibility access in System Settings > Privacy & Security.
    Check the release notes for signing status and first-launch instructions:
      https://github.com/pikecode/LumiSnap/releases
  EOS
end
