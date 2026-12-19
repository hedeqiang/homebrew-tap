cask "stash" do
  version "0.1.0-beta.16"
  sha256 "ade291ad66d4e30e39e84ba289534c2cc86a9d20a3cd738129395909b26e67ef"

  url "https://github.com/hedeqiang/stash/releases/download/v#{version}/Stash-#{version}.zip"
  name "Stash"
  desc "Menu bar capture, clipboard history and translation"
  homepage "https://github.com/hedeqiang/stash"

  auto_updates true
  depends_on macos: :sequoia

  app "Stash.app"
end
