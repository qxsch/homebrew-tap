cask "container-desktop-ui" do
  arch arm: "arm64", intel: "x64"

  version "0.25.0"
  sha256 arm:   "ca59a1c589b4bba5fea3e5809792e22dd01c5e53ad8405285755307efed69783",
         intel: "f492cb21443ad33ace289d4f7c9d7ba4a92d5590aedbf6f745653f8279ae879a"

  url "https://github.com/qxsch/ContainerDesktop/releases/download/v#{version}/ContainerDesktop-#{version}-macos-#{arch}-ui.dmg"
  name "Container Desktop"
  desc "Desktop for containers on Docker Desktop, Rancher Desktop, Colima or OrbStack"
  homepage "https://github.com/qxsch/ContainerDesktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "container-desktop-full"
  depends_on macos: :ventura

  app "Container Desktop.app"

  uninstall quit: "dev.qxsch.containerdesktop"

  zap trash: [
    "~/Library/Application Support/dev.qxsch.containerdesktop",
    "~/Library/Caches/dev.qxsch.containerdesktop",
    "~/Library/Saved Application State/dev.qxsch.containerdesktop.savedState",
    "~/Library/WebKit/dev.qxsch.containerdesktop",
  ]
end
