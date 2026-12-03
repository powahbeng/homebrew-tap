cask "crate" do
  version "0.1.0"
  sha256 "cc1fe4da2f59e5c25ef83bf1fe5797227aac522eb71fa4d936ca7e58773e797b"

  url "https://github.com/powahbeng/crate/releases/download/v#{version}/Crate_#{version}_aarch64.dmg"
  name "Crate"
  desc "Tag music, build playlists and sync them to a player's SD card"
  homepage "https://github.com/powahbeng/crate"

  depends_on arch: :arm64
  depends_on :macos

  app "Crate.app"

  zap trash: "~/Library/Application Support/app.crate.desktop"

  caveats <<~EOS
    Crate is not signed by Apple yet. If macOS will not open it, run:
      xattr -dr com.apple.quarantine /Applications/Crate.app
  EOS
end
