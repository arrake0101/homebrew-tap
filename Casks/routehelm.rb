cask "routehelm" do
  version "1.0.0"

  on_arm do
    sha256 "7f5e4ea70e4ec30bf22cdf269f402227f5da046344ae618f5246e7b93cb61deb"
    url "https://github.com/arrake0101/routehelm/releases/download/v#{version}/RouteHelm_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "cd5e5189eea29de018af8ccb2ed6251264941eaffc52a74eb8adf497bb618e6f"
    url "https://github.com/arrake0101/routehelm/releases/download/v#{version}/RouteHelm_#{version}_x64.dmg"
  end

  name "RouteHelm"
  desc "Cross-platform desktop host operations workbench, folder-as-flow orchestrator, and zero-trust AI ops assistant"
  homepage "https://github.com/arrake0101/routehelm"

  app "RouteHelm.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/RouteHelm.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/io.routehelm.desktop",
    "~/Library/Application Support/RouteHelm",
    "~/Library/Caches/io.routehelm.desktop",
    "~/Library/Caches/RouteHelm",
    "~/Library/Preferences/io.routehelm.desktop.plist",
  ]
end
