cask "spatire" do
  version "0.1.1"
  sha256 "38d32140f779eb4591cbd6fc97408eb290e4615da4d84664c5baa0819b959aa0"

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
