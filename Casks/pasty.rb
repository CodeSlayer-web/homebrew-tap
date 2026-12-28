cask "pasty" do
  version "1.1.2"
  sha256 "1ce2662b1c7119027cde196b40777b027518a61c83acdb3d34c13d231b310ad9"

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
