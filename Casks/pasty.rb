cask "pasty" do
  version "1.2.0"
  sha256 "0eb89bcaf9f484d611089a15b73c2b43758d49026317f65bb548461effeda8db"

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

    To paste for you, PASTY has to be allowed under Privacy & Security, in the
    list called Accessibility, Device Control and Data Access, or System & App
    Protection Override, depending on your macOS version. After an update,
    remove PASTY from that list and add it again.
  EOS
end
