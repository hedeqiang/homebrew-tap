cask "stash" do
  version "0.1.0-beta.9"
  sha256 "856e4c0cdd9ee5ff8f888078dc344c46d2da1a596a87a2916587780dcb6c3492"

  url "https://github.com/hedeqiang/stash/releases/download/v#{version}/Stash-#{version}.zip"
  name "Stash"
  desc "Menu bar capture, clipboard history and translation"
  homepage "https://github.com/hedeqiang/stash"

  depends_on macos: :sequoia

  app "Stash.app"
end
