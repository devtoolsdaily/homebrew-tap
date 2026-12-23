cask "devtools-daily-3d" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.1"
  sha256 arm:   "1104161199f166cc09523fac86b705da787e4697c4d48c5c0e56aaf77472365f",
         intel: "552dba0f11ead1d9b64ef7c44035e0b9bf42a6e2190fb59d1504299edc3da5fd"

  url "https://downloads-3d.monkeyskates.dev/3d/releases/macos-#{arch}/#{version}/DevTools_Daily_3D.dmg",
      verified: "downloads-3d.monkeyskates.dev/"
  name "DevTools Daily 3D"
  desc "Code-first 3D CAD studio with native OpenSCAD, live preview, and AI workflows"
  homepage "https://www.devtoolsdaily.com/3d/"

  livecheck do
    url "https://downloads-3d.monkeyskates.dev/3d/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "DevTools Daily 3D.app"

  zap trash: [
    "~/Library/Application Support/com.devtoolsdaily.studio3d",
    "~/Library/Caches/com.devtoolsdaily.studio3d",
    "~/Library/Preferences/com.devtoolsdaily.studio3d.plist",
    "~/Library/WebKit/com.devtoolsdaily.studio3d",
  ]
end
