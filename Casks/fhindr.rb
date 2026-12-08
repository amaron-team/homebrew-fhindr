cask "fhindr" do
  arch arm: "-arm64", intel: ""

  version "1.6.2"

  # Build sha's arm64 and normal dmg
  sha256 arm:   "a461431f27fa386ba23ec4b9ce64ac58e1e26a3dbc6e0eb4ab9c5ed64d474f25",
         intel: "0102803bb9741171c426a468854c2e210723967ce6adaa980bb36dfaed348c11"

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
