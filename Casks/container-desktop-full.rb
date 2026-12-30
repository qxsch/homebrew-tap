cask "container-desktop-full" do
  arch arm: "arm64", intel: "x64"

  version "0.24.1"
  sha256 arm:   "ce175bf3d7e4e6b1b680511b721b0507b6d324a436567bbb076a0d7a7c62b90d",
         intel: "17d78e453b1066d0315a925399f7a83f4052bcf4169ce946cb494774061bf741"

  url "https://github.com/qxsch/ContainerDesktop/releases/download/v#{version}/ContainerDesktop-#{version}-macos-#{arch}-full.dmg"
  name "Container Desktop (full edition)"
  desc "Desktop for containers with its own Docker Engine in a Lima VM"
  homepage "https://github.com/qxsch/ContainerDesktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "container-desktop"
  depends_on macos: :ventura

  app "Container Desktop.app"

  uninstall quit: "dev.qxsch.containerdesktop"

  # ~/.container-desktop holds the engine's VM and its data disk: every container, image and volume.
  zap trash: [
    "~/.container-desktop",
    "~/Library/Application Support/dev.qxsch.containerdesktop",
    "~/Library/Caches/dev.qxsch.containerdesktop",
    "~/Library/Saved Application State/dev.qxsch.containerdesktop.savedState",
    "~/Library/WebKit/dev.qxsch.containerdesktop",
  ]

  caveats <<~EOS
    The engine's VM keeps running until you quit it from the app. Uninstalling keeps its data in
    ~/.container-desktop; `brew uninstall --zap --cask container-desktop-full` removes it too.
    The app links `docker` into /usr/local/bin only when nothing else is there; remove that link yourself
    if it points into ~/.container-desktop after uninstalling.
  EOS
end
