cask "stash" do
  version "0.1.0-beta.5"
  sha256 "d84bf8ba1e0da52286901f984d045cb6454faeeaf83737ad763a22295b157714"

  url "https://github.com/hedeqiang/stash/releases/download/v#{version}/Stash-#{version}.zip"
  name "Stash"
  desc "Menu bar capture, clipboard history and translation"
  homepage "https://github.com/hedeqiang/stash"

  depends_on macos: :sequoia

  app "Stash.app"
end
