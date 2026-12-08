cask "spatire" do
  version "0.2.0"
  sha256 "76eee55e5d9ad1e72c25326cc68739741ab4d43e6c90c8a48ccaa99eba3681c2"

  url "https://github.com/Narcissus-tazetta/Spatire/releases/download/v#{version}/Spatire-macos-v#{version}.zip"
  name "Spatire"
  desc "Save your desktops and windows, and restore them exactly"
  homepage "https://github.com/Narcissus-tazetta/Spatire"

  depends_on macos: ">= :tahoe"
  depends_on arch: :arm64

  app "Spatire.app"

  zap trash: [
    "~/Library/Application Support/Spatire",
    "~/Library/Preferences/io.github.narcissus-tazetta.spatire.plist",
  ]

  caveats <<~EOS
    Spatire is not notarized. If macOS blocks the first launch, open
    System Settings → Privacy & Security and choose "Open Anyway".
    Spatire needs Accessibility access to move windows.
  EOS
end
