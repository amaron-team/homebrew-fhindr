cask "fhindr" do
  arch arm: "-arm64", intel: ""

  version "1.6.3"

  # Build sha's arm64 and normal dmg
  sha256 arm:   "43aaf840b66bacc937dab99fef81eb0da8f0025aab1df6f87d2759447779d6db",
         intel: "23f98e3d2342fb0171c6809a682711b40a70c10bc92eecf19eb7683f6699f2ac"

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
