cask "uribridge" do
  version "1.0.2"
  sha256 "c9c8d1a48cb96d247553ded8133bd7dbe032b00b808e6a347316b83d3e3827fa"

  url "https://github.com/onecot/uribridge/releases/download/v#{version}/URIBridge-#{version}-macos-universal.zip"
  name "URIBridge"
  desc "Zero-idle-RAM native Swift URL router for macOS"
  homepage "https://github.com/onecot/uribridge"

  depends_on macos: :ventura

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
