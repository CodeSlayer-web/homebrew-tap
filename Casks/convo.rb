cask "convo" do
  version "1.1.1"
  sha256 "fcb26aaf4453607d28135506c132e151d5ea2a03398c9ab20e6eb1d8561b300d"

  url "https://github.com/CodeSlayer-web/homebrew-tap/releases/download/convo-#{version}/Convo_#{version}_aarch64.dmg"
  name "Convo"
  desc "Offline speech-to-text dictation"
  homepage "https://github.com/CodeSlayer-web/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Convo.app"

  uninstall quit: "com.codeslayer.convo"

  zap trash: [
    "~/Library/Application Support/com.codeslayer.convo",
    "~/Library/Caches/com.codeslayer.convo",
    "~/Library/Logs/com.codeslayer.convo",
    "~/Library/Preferences/com.codeslayer.convo.plist",
    "~/Library/WebKit/com.codeslayer.convo",
  ]

  caveats <<~EOS
    Convo is not notarized by Apple. If macOS blocks it, open
    System Settings > Privacy & Security and click Open Anyway.

    Convo needs Microphone and Accessibility access to hear you and type for
    you. After an update, remove Convo from the Accessibility list and add it
    again.
  EOS
end
