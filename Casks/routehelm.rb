cask "routehelm" do
  version "1.4.0"

  on_arm do
    sha256 "98ee605336862b98b9648640748c2c06624ee976d711c6d8630168b4f16b382e"
    url "https://github.com/arrake0101/routehelm/releases/download/v#{version}/RouteHelm_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "4d2f1a3f36b31703ec2829245c1834d2b2a713ae263c91d085efaed049c20ceb"
    url "https://github.com/arrake0101/routehelm/releases/download/v#{version}/RouteHelm_#{version}_x64.dmg"
  end

  name "RouteHelm"
  desc "AI-native local-first desktop app for the full VPS-to-proxy lifecycle"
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
