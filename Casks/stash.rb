cask "stash" do
  version "0.1.0-beta.1"
  sha256 "8a24fcc85a60262d05eb1b33768b97e2afb5e384e0ade43b7ee2b094a9854dc8"

  url "https://github.com/hedeqiang/stash/releases/download/v#{version}/Stash-#{version}.zip"
  name "Stash"
  desc "Menu bar capture, clipboard history and translation"
  homepage "https://github.com/hedeqiang/stash"

  depends_on macos: ">= :sequoia"

  app "Stash.app"
end
