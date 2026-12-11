cask "slots" do
  version "0.2.0"
  sha256 "f6f3e8a1f43283c490463f05ec59b03c8ad40d6919b06b9eaf21f4330222d9be"

  url "https://github.com/vieitesss/slots/releases/download/v#{version}/Slots-#{version}.zip"
  name "Slots"
  desc "Capture screenshots, mark them up and copy them into agent chats"
  homepage "https://github.com/vieitesss/slots"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Slots.app"

  uninstall quit: "io.github.vieitesss.Slots"

  zap trash: [
    "~/Library/Application Support/io.github.vieitesss.Slots",
    "~/Library/Caches/io.github.vieitesss.Slots",
    "~/Library/Preferences/io.github.vieitesss.Slots.plist",
  ]

  caveats <<~EOS
    Slots is signed but not notarized by Apple, so macOS blocks its first launch.
    After the first launch attempt, open System Settings > Privacy & Security
    and choose Open Anyway next to the message about Slots.
    Repeat this after each upgrade.
  EOS
end
