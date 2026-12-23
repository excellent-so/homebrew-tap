cask "excellent" do
  version "1.17.4"
  sha256 "f08733b96f02bbb21374abc03c82f1a2f4fcc0bd04812e94659f012b5b6cb656"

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
