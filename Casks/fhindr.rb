cask "fhindr" do
  arch arm: "-arm64", intel: ""

  version "1.6.1"

  # Build sha's arm64 and normal dmg
  sha256 arm:   "8e86dd12016095cc0eadb88ff1fefb2e41291d2461786cb6f418fab633b4790b",
         intel: "5f6558a3e56e70bddda0cef15ae4b8853f37c21bb08e845a19c9f6df14ba9747"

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
