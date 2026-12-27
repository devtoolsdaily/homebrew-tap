cask "devtools-daily-3d" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.0"
  sha256 arm:   "6dfd6907a3a3f255fb4ce99dce436e12e5c80b247153f6941769b85921bf7528",
         intel: "c6d658a8448ad30ea085a237283236cd4afb699e3fc456dbb5dc926aba113ed0"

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
