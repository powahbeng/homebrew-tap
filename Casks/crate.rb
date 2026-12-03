cask "crate" do
  version "0.1.1"
  sha256 "59d0a9a75d1a24c639864848fcfa372e9e3ea8af327746653eba860b14511ec4"

  url "https://github.com/powahbeng/crate/releases/download/v#{version}/Crate_#{version}_aarch64.dmg"
  name "Crate"
  desc "Tag music, build playlists and sync them to a player's SD card"
  homepage "https://github.com/powahbeng/crate"

  depends_on arch: :arm64
  depends_on :macos

  app "Crate.app"

  zap trash: "~/Library/Application Support/app.crate.desktop"

  caveats <<~EOS
    Crate is not signed by Apple yet. The first time it is blocked, open
    System Settings > Privacy & Security and click "Open Anyway" next to Crate.
  EOS
end
