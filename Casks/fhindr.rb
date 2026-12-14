cask "fhindr" do
  arch arm: "-arm64", intel: ""

  version "1.6.3"

  # Build sha's arm64 and normal dmg
  sha256 arm:   "38ae3dedb54a761f1064c7aa7d78319bbe089cb2438e60d835c328392d02663b",
         intel: "5c60606f72c79d2a63fd79e2f16ae1853875f5e4932d3f0c565374e9671d975c"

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
