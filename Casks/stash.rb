cask "stash" do
  version "0.1.0-beta.3"
  sha256 "9efbc7046a84903c81a755ff2b8e1ed6cf18f11e534a47d7f64cb79ad4a60e05"

  url "https://github.com/hedeqiang/stash/releases/download/v#{version}/Stash-#{version}.zip"
  name "Stash"
  desc "Menu bar capture, clipboard history and translation"
  homepage "https://github.com/hedeqiang/stash"

  depends_on macos: :sequoia

  app "Stash.app"
end
