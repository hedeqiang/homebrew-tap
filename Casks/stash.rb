cask "stash" do
  version "0.1.0-beta.18"
  sha256 "0d9428cc868486e6f5e3a724125ef5d4daefc6bfbe97fee748bc483e12854263"

  url "https://github.com/hedeqiang/stash/releases/download/v#{version}/Stash-#{version}.zip"
  name "Stash"
  desc "Menu bar capture, clipboard history and translation"
  homepage "https://github.com/hedeqiang/stash"

  auto_updates true
  depends_on macos: :sequoia

  app "Stash.app"
end
