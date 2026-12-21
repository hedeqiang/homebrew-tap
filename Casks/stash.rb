cask "stash" do
  version "0.1.0-beta.17"
  sha256 "1a0e6a7561ef799db85b8755919a2a97964c550413c9d6c85c2a05982de96e34"

  url "https://github.com/hedeqiang/stash/releases/download/v#{version}/Stash-#{version}.zip"
  name "Stash"
  desc "Menu bar capture, clipboard history and translation"
  homepage "https://github.com/hedeqiang/stash"

  auto_updates true
  depends_on macos: :sequoia

  app "Stash.app"
end
