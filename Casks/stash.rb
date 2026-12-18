cask "stash" do
  version "0.1.0-beta.2"
  sha256 "ad1fbd3823699c85db128951b416fd7d593b35ee155ff06a30040d236b7c007d"

  url "https://github.com/hedeqiang/stash/releases/download/v#{version}/Stash-#{version}.zip"
  name "Stash"
  desc "Menu bar capture, clipboard history and translation"
  homepage "https://github.com/hedeqiang/stash"

  depends_on macos: :sequoia

  app "Stash.app"
end
