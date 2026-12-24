cask "uribridge" do
  version "1.0.1"
  sha256 "677b2ff3d6d0bc480aced48f7243dfa0d95996544215818eb793adbbcb5f6ebb"

  url "https://github.com/onecot/uribridge/releases/download/v#{version}/URIBridge-#{version}-macos-universal.zip"
  name "URIBridge"
  desc "Zero-idle-RAM native Swift URL router for macOS"
  homepage "https://github.com/onecot/uribridge"

  depends_on macos: ">= :ventura"

  app "URIBridge.app"
  binary "#{appdir}/URIBridge.app/Contents/MacOS/URIBridge", target: "uribridge"

  caveats <<~EOS
    Because URIBridge is ad-hoc signed (not notarized with an Apple Developer ID),
    install with `--no-quarantine` or run:
      xattr -dr com.apple.quarantine /Applications/URIBridge.app

    Then select URIBridge in:
      System Settings → Desktop & Dock → Default web browser
  EOS

  zap trash: "~/.config/uribridge"
end
