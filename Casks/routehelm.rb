cask "routehelm" do
  version "2.0.0"

  on_arm do
    sha256 "464814754f4ac431b848c0f1d113c7bc526b5ed541c9bd28df689fe972dd35da"
    url "https://github.com/arrake0101/routehelm/releases/download/v#{version}/RouteHelm_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "e960787e4a20581dda9d65511c27f4f7a6425ee3fe54e6fa5da9a9eccd4c628d"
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

  caveats <<~EOS
    Installs the default Slim build (SSH/SFTP/Monitoring/Flows/AI work offline).
    Official sing-box is downloaded and SHA-256 verified on demand when you first
    use Local Proxy or Speedtest. For offline/air-gapped installs, download the
    -full.dmg package from GitHub Releases.
  EOS

  zap trash: [
    "~/Library/Application Support/io.routehelm.desktop",
    "~/Library/Application Support/RouteHelm",
    "~/Library/Caches/io.routehelm.desktop",
    "~/Library/Caches/RouteHelm",
    "~/Library/Preferences/io.routehelm.desktop.plist",
  ]
end
