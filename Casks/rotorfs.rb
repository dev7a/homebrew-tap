cask "rotorfs" do
  version "0.1.0-beta.12,175"
  sha256 "fe9c30170b3f540c094284718f7916eb9000b5420710675f73e17fbf694f1ddc"

  url "https://github.com/dev7a/rotorfs/releases/download/v#{version.csv.first}/RotorFS-#{version.csv.first}-#{version.csv.second}.dmg"
  name "RotorFS"
  desc "Fast shared folders between Mac computers over Thunderbolt 5"
  homepage "https://dev7a.github.io/rotorfs/"

  livecheck do
    url :url
    regex(/^RotorFS-(\d+(?:\.\d+)+(?:-beta\.\d+)?)-(\d+)\.dmg$/)
    strategy :github_releases do |json, regex|
      json.flat_map do |release|
        next [] if release["draft"]

        release["assets"].filter_map do |asset|
          match = asset["name"].match(regex)
          "#{match[1]},#{match[2]}" if match
        end
      end
    end
  end

  depends_on macos: :golden_gate

  app "RotorFS.app"
  binary "#{appdir}/RotorFS.app/Contents/Helpers/rotorfs"
end
