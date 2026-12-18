cask "stash" do
  version "0.1.0-beta.8"
  sha256 "313db9327a3bd70ac32532b93ff5add6e214744d4e4572577314be10cfa33c34"

  url "https://github.com/hedeqiang/stash/releases/download/v#{version}/Stash-#{version}.zip"
  name "Stash"
  desc "Menu bar capture, clipboard history and translation"
  homepage "https://github.com/hedeqiang/stash"

  depends_on macos: :sequoia

  app "Stash.app"
end
