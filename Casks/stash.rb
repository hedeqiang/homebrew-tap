cask "stash" do
  version "0.1.0-beta.4"
  sha256 "a99863995c39a9b5f66b8a85bd56d3a58c5c17ef7f6965af4ed73a54bbd93c9a"

  url "https://github.com/hedeqiang/stash/releases/download/v#{version}/Stash-#{version}.zip"
  name "Stash"
  desc "Menu bar capture, clipboard history and translation"
  homepage "https://github.com/hedeqiang/stash"

  depends_on macos: :sequoia

  app "Stash.app"
end
