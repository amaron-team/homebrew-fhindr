cask "fhindr" do
  arch arm: "-arm64", intel: ""

  version "1.6.1"

  # Build sha's arm64 and normal dmg
  sha256 arm:   "8cbdfb4da2bc46653bf869a6ab8ee91494e135d025d20cd03e9956d7abfc8c3a",
         intel: "51ed06e04c28205c559ed85191e4ea6989457d73dd7e0563c0c279a58362739c"

  url "https://github.com/amaron-team/fhindr/releases/download/#{version}/Fhindr-#{version}#{arch}.dmg"
  name "Fhindr"
  desc "Visualization tool for FHIR (Fast Healthcare Interoperability Resources)"
  homepage "https://github.com/amaron-team/fhindr"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Fhindr.app"

  zap trash: [
    "~/Library/Application Support/fhindr",
    "~/Library/Preferences/be.amaron.fhindr.plist",
    "~/Library/Saved Application State/be.amaron.fhindr.savedState",
  ]
end
