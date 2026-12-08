cask "dockmorph" do
  version "0.1.1"
  sha256 "3b575e46d0bcea9fd4a2bb46a1694d3322034e2b0fcc806ec188e4f35e0f4b23"

  url "https://github.com/Narcissus-tazetta/DockMorph/releases/download/v#{version}/DockMorph-macos-v#{version}.zip"
  name "DockMorph"
  desc "Change app icons to your own images and animate them in the Dock"
  homepage "https://github.com/Narcissus-tazetta/DockMorph"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "DockMorph.app"

  zap trash: [
    "~/Library/Preferences/app.dockmorph.DockMorph.plist",
    "~/Library/Saved Application State/app.dockmorph.DockMorph.savedState",
  ]

  caveats <<~EOS
    DockMorph is not notarized. If macOS blocks the first launch, open
    System Settings → Privacy & Security and choose "Open Anyway".
    Before uninstalling, choose Settings → Restore Everything and Quit in DockMorph
    (or run dockmorph remove-all) to restore app icons and the Dock.
  EOS
end
