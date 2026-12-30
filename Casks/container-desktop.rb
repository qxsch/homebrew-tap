cask "container-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.24.1"
  sha256 arm:   "e2e1ca5471f0a5a495fb1db67f4f27c78d546b41340e8bb200d2c6cbbbf11bf1",
         intel: "27631bbdfc36ace1059111fd0368aa25ee7820bb230ab7723b7c65f6f3c2cb6b"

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
