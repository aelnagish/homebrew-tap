cask "fotohaus" do
  version "1.0.3"
  sha256 "7de1e2bc62ec92a867e2ebd2546c6d9af2547e5f3631fe4d6d97173e283f14ce"

  url "https://github.com/aelnagish/Fotohaus/releases/download/v#{version}/Fotohaus-#{version}-arm64.dmg"
  name "Fotohaus"
  desc "Private photo organizer with on-device faces, search and editing"
  homepage "https://aelnagish.github.io/Fotohaus/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Fotohaus.app"
  binary "#{appdir}/Fotohaus.app/Contents/MacOS/fotohaus-cli"

  # Fotohaus is not notarized yet. Clearing the download quarantine flag lets it
  # open without the "damaged" warning, the same step INSTALL.md describes.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Fotohaus.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Fotohaus",
    "~/Library/Caches/Fotohaus",
    "~/Library/Preferences/app.fotohaus.Fotohaus.plist",
    "~/Library/Saved Application State/app.fotohaus.Fotohaus.savedState",
  ]
end
