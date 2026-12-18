cask "stash" do
  version "0.1.0-beta.6"
  sha256 "59dabcd6a8da3366be17ae3991abf309873553ba346848a9877e24fa4565783e"

  url "https://github.com/hedeqiang/stash/releases/download/v#{version}/Stash-#{version}.zip"
  name "Stash"
  desc "Menu bar capture, clipboard history and translation"
  homepage "https://github.com/hedeqiang/stash"

  depends_on macos: :sequoia

  app "Stash.app"
end
