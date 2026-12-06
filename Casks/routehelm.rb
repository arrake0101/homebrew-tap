cask "routehelm" do
  version "1.2.0"

  on_arm do
    sha256 "4e846483da51bdcccf658d23b2d10a2059b686282c27a478a257e5ab2a9b50b0"
    url "https://github.com/arrake0101/routehelm/releases/download/v#{version}/RouteHelm_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "c0f36cd9e742236ec9ccd16c3f64fa8cefe50c8906c5ea9e41247dbad90458df"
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
