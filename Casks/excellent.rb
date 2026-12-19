cask "excellent" do
  version "1.15.0"
  sha256 "123cc65b8d38d43827d2d5f00a97d8282abffbca97a911a03c1e9744547864a7"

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
