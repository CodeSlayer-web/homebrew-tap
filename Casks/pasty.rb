cask "pasty" do
  version "1.0.0"
  sha256 "ad3c843eae1769caf9a2a96be480fcd7c6bca7fdf4f23c095466eb9b3461d744"

  url "https://github.com/CodeSlayer-web/homebrew-tap/releases/download/pasty-#{version}/PASTY-#{version}.dmg"
  name "PASTY"
  desc "Clipboard manager"
  homepage "https://github.com/CodeSlayer-web/homebrew-tap"

  depends_on macos: :sonoma

  app "PASTY.app"

  uninstall quit: "io.github.codeslayer-web.PASTY"

  zap trash: [
    "~/Library/Application Scripts/io.github.codeslayer-web.PASTY",
    "~/Library/Containers/io.github.codeslayer-web.PASTY",
  ]

  caveats <<~EOS
    PASTY is not notarized by Apple yet. If macOS blocks it, open
    System Settings > Privacy & Security and click Open Anyway.
  EOS
end
