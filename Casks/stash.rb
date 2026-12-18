cask "stash" do
  version "0.1.0-beta.10"
  sha256 "ee1005582145bf0345ce78388fc2e6f0e0411512d4be02d05b3191bad3f2188e"

  url "https://github.com/hedeqiang/stash/releases/download/v#{version}/Stash-#{version}.zip"
  name "Stash"
  desc "Menu bar capture, clipboard history and translation"
  homepage "https://github.com/hedeqiang/stash"

  depends_on macos: :sequoia

  app "Stash.app"
end
