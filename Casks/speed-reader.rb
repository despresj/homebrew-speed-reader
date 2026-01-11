cask "speed-reader" do
  version "0.1.0"
  sha256 "e13aedf79b5e670e7a3569315f7509a47ec0864330119c84b98093d12fd8aa6e"

  url "https://github.com/despresj/speed-reader/releases/download/v#{version}/SpeedReader.zip"
  name "Speed Reader"
  desc "macOS speed-reading app"
  homepage "https://github.com/despresj/speed-reader"

  depends_on macos: ">= :sonoma"

  app "Speed Reader.app"

  zap trash: [
    "~/Library/Application Support/SpeedReader",
    "~/Library/Caches/com.quickspec.speedreader",
    "~/Library/Preferences/com.quickspec.speedreader.plist",
    "~/Library/Saved Application State/com.quickspec.speedreader.savedState",
  ]
end
