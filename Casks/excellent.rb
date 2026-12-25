cask "excellent" do
  version "1.17.7"
  sha256 "1c371e8d8219ae145e56d148aa5e2aed4c06310a8cdb0ff37bc9f89301c78957"

  url "https://www.excellent.so/download/mac/Excellent-#{version}.dmg"
  name "Excellent"
  desc "See what your AI agents did, from the logs they keep locally"
  homepage "https://www.excellent.so/"

  livecheck do
    url "https://www.excellent.so/mac/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Excellent.app"

  uninstall quit: "so.excellent.watch"

  # No zap stanza on purpose: Excellent's data folder can hold the only copy of a backup key.
end
