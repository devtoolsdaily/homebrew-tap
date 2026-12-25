cask "devtools-daily-3d" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.0"
  sha256 arm:   "2d67866bb459b9d9b3f2a9f94d2de4cb92d3804ceabefb2dcabe17eecaaaacea",
         intel: "805fd7a394cfb18d73bf33d043a037b84223c849679f31f0c93f473925f2ffb0"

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
