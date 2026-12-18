cask "stash" do
  version "0.1.0-beta.7"
  sha256 "cd11b3a93d8ffa5e12a14ea31b87331b28b08d48c6ad2b283b2c788ad258defa"

  url "https://github.com/hedeqiang/stash/releases/download/v#{version}/Stash-#{version}.zip"
  name "Stash"
  desc "Menu bar capture, clipboard history and translation"
  homepage "https://github.com/hedeqiang/stash"

  depends_on macos: :sequoia

  app "Stash.app"
end
