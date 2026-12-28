cask "convo" do
  version "1.1.0"
  sha256 "15cbac8f44e11d1262f2f5a28e5bc919d8a3f7148c0bcb6a5397845ad337b9a4"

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
