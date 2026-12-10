cask "excellent" do
  version "1.8.5"
  sha256 "928d3a0c172f74a86a1f913338c8dec95669a84fef302793fc7d4458853ffca0"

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
