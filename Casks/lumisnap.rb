cask "lumisnap" do
  version "1.0.0"
  sha256 "eee20b4b189aad97a4ceed3b4065988c9d1e73625d4b687ae222e4da1bef1bb4"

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
