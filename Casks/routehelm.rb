cask "routehelm" do
  version "1.1.0"

  on_arm do
    sha256 "86a6f98897c1d9e94ae04b8d39f0329a09750502330b66f94aaf50a9c86ecf20"
    url "https://github.com/arrake0101/routehelm/releases/download/v#{version}/RouteHelm_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "df3a00fc71d7f940dcd4468a7d9706087bc3374f2696bab64bed0dbc186c661f"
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
