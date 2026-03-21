cask "flare" do
  version "1.0.0"
  sha256 "b64abb33a5bef6fd2340a72ebaa9c6d568f49f14c1f1ef5d9eddaf5d8ef52675"

  url "https://github.com/sailedev/flare/releases/download/v#{version}/Flare-#{version}.dmg"
  name "Flare"
  desc "Screenshot tool that lives in the menu bar"
  homepage "https://github.com/sailedev/flare"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Flare.app"

  zap trash: [
    "~/Library/Application Support/com.saile.flare",
    "~/Library/Caches/com.saile.flare",
    "~/Library/Preferences/com.saile.flare.plist",
  ]
end
