cask "rotorfs" do
  version "0.1.0-beta.12,175"
  sha256 "fe9c30170b3f540c094284718f7916eb9000b5420710675f73e17fbf694f1ddc"

  url "https://github.com/dev7a/rotorfs/releases/download/v#{version.csv.first}/RotorFS-#{version.csv.first}-#{version.csv.second}.dmg"
  name "RotorFS"
  desc "Fast shared folders between computers over Thunderbolt 5"
  homepage "https://dev7a.github.io/rotorfs/"

  depends_on macos: :golden_gate

  app "RotorFS.app"
  binary "#{appdir}/RotorFS.app/Contents/Helpers/rotorfs"
end
