cask "spatire" do
  version "0.1.0"
  sha256 "065b6d7efd412879b510939bb681679833767c121ae71be8175d6a9775c4b5ea"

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
