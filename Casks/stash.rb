cask "stash" do
  version "0.1.0-beta.13"
  sha256 "a18dd829246a07eaaa6f850cc9c2945386067e88d3dc4383b2e6c0ed8a71a12b"

  url "https://github.com/hedeqiang/stash/releases/download/v#{version}/Stash-#{version}.zip"
  name "Stash"
  desc "Menu bar capture, clipboard history and translation"
  homepage "https://github.com/hedeqiang/stash"

  auto_updates true
  depends_on macos: :sequoia

  app "Stash.app"
end
