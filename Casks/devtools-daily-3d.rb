cask "devtools-daily-3d" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.1"
  sha256 arm:   "967ad7267918b43e8fed2d9cce5de694d7f9e4c5d8c6c5bd7e2d077b4280838d",
         intel: "192361908b18bcf08bdfa2c748ff20d973880076d05394c5ce93406ebd37cf75"

  url "https://downloads-3d.monkeyskates.dev/3d/releases/macos-#{arch}/#{version}/DevTools_Daily_3D.dmg"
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
  depends_on macos: :monterey

  app "DevTools Daily 3D.app"

  zap trash: [
    "~/Library/Application Support/com.devtoolsdaily.studio3d",
    "~/Library/Caches/com.devtoolsdaily.studio3d",
    "~/Library/Preferences/com.devtoolsdaily.studio3d.plist",
    "~/Library/WebKit/com.devtoolsdaily.studio3d",
  ]
end
