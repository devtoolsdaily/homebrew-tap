cask "devtools-daily-3d" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:   "9dbe7ebd3b3ff68250f921645ee0808ff534bc39b34c8f873656a78f7d2139b5",
         intel: "7b4c485e28e0ac317fb4c24e97d71a46bcb7b505988faa793286a39776f4a40b"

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
