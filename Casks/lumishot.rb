cask "lumishot" do
  version "1.5.2"
  sha256 "9c18efca3bea5659c83c80a2aff207d09a325568ebb1300358678291bce83a23"

  url "https://github.com/pikecode/LumiShot/releases/download/v#{version}/LumiShot-#{version}-universal.dmg"
  name "LumiShot"
  desc "Free, open-source, 100% offline macOS screenshot, annotation, OCR, and recording tool"
  homepage "https://github.com/pikecode/LumiShot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "LumiShot.app"

  zap trash: [
    "~/Library/Application Support/LumiShot",
    "~/Library/Caches/com.pikecode.LumiShot",
    "~/Library/Preferences/com.pikecode.LumiShot.plist",
    "~/Library/Saved Application State/com.pikecode.LumiShot.savedState",
  ]

  caveats <<~EOS
    If macOS Gatekeeper blocks the app (ad-hoc signed), install with:
      brew install --cask --no-quarantine pikecode/tap/lumishot

    On first launch, grant Screen Recording (and Microphone if needed) permissions in:
      System Settings -> Privacy & Security -> Screen & System Audio Recording
  EOS
end
