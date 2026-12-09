cask "fotohaus" do
  version "1.0.4"
  sha256 "c3bde16931ae74f2118f5aa8c3a4c2fcee8e3dfff049de1dd8f682aa9f79f1c8"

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
