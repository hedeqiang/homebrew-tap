cask "stash" do
  version "0.1.0-beta.12"
  sha256 "2a672d9936f6d4ebc39b1fc4e30c416d15918600a15ff16d984677f1bd40862f"

  url "https://github.com/hedeqiang/stash/releases/download/v#{version}/Stash-#{version}.zip"
  name "Stash"
  desc "Menu bar capture, clipboard history and translation"
  homepage "https://github.com/hedeqiang/stash"

  auto_updates true
  depends_on macos: :sequoia

  app "Stash.app"
end
