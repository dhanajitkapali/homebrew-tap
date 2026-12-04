cask "ferry" do
  version "0.2.15"
  sha256 "24102afff75954967ea19e6e50c46767ad6b81e7037545be98212c6d06598532"

  url "https://github.com/dhanajitkapali/homebrew-tap/releases/download/ferry-v#{version}/Ferry-#{version}.zip"
  name "Ferry"
  desc "Share photos and files with your phones and TV over Wi-Fi, no cloud"
  homepage "https://github.com/dhanajitkapali/homebrew-tap#ferry"

  livecheck do
    url "https://github.com/dhanajitkapali/homebrew-tap"
    regex(/^ferry[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :sonoma

  app "Ferry.app"

  uninstall quit: "com.dhanajitkapali.ferry"

  zap trash: [
    "~/Library/Containers/com.dhanajitkapali.ferry",
    "~/Library/Containers/com.dhanajitkapali.ferry.share",
    "~/Library/Containers/com.dhanajitkapali.ferry.widget",
    "~/Library/Group Containers/group.com.dhanajitkapali.ferry",
  ]

  caveats <<~EOS
    Ferry is not notarized, so macOS blocks its first launch. Open Ferry once,
    then go to System Settings > Privacy & Security and click "Open Anyway".

    Ferry is ad-hoc signed: after each upgrade macOS asks again for Photos and
    Local Network access. Files you received stay in ~/Downloads/Ferry.
  EOS
end
