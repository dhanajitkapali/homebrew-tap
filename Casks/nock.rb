cask "nock" do
  version "0.1.0"
  sha256 "03dff9f2898f8cf1495783b23937cc7702b812ef596cb55200e67d482ac6f67f"

  url "https://github.com/dhanajitkapali/homebrew-tap/releases/download/nock-v#{version}/Nock-#{version}.zip"
  name "Nock"
  desc "To-do list and widgets in the menu bar and notch"
  homepage "https://github.com/dhanajitkapali/homebrew-tap#nock"

  livecheck do
    url "https://github.com/dhanajitkapali/homebrew-tap"
    regex(/^nock[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :tahoe

  app "Nock.app"

  uninstall quit: "com.dhanajit.Nock"

  zap trash: [
    "~/Library/Application Support/Nock",
    "~/Library/Caches/com.dhanajit.Nock",
    "~/Library/HTTPStorages/com.dhanajit.Nock",
    "~/Library/Preferences/com.dhanajit.Nock.plist",
    "~/Library/Saved Application State/com.dhanajit.Nock.savedState",
  ]

  caveats <<~EOS
    Nock is not notarized, so macOS blocks its first launch. Open Nock once,
    then go to System Settings > Privacy & Security and click "Open Anyway".

    Nock is ad-hoc signed: after each upgrade macOS asks again for the
    permissions you gave it (Calendar, Camera, Microphone, Automation).
  EOS
end
