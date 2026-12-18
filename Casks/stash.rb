cask "stash" do
  version "0.1.0-beta.11"
  sha256 "6dc0f935d73681941b5d8151f243143e262b4a997e43b508d9efba9e5069def3"

  url "https://github.com/hedeqiang/stash/releases/download/v#{version}/Stash-#{version}.zip"
  name "Stash"
  desc "Menu bar capture, clipboard history and translation"
  homepage "https://github.com/hedeqiang/stash"

  depends_on macos: :sequoia

  app "Stash.app"
end
