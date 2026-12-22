cask "teleport-location" do
  version "0.5.0"
  sha256 "6b40aed711ee50da9885eb637e526dbcda900ed7e174d778ff8572eee809e891"

  url "https://github.com/samuelhe52/Teleport/releases/download/v#{version}/Teleport.#{version}.dmg"
  name "Teleport"
  desc "Simulate iOS device locations"
  homepage "https://github.com/samuelhe52/Teleport"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Teleport.app"

  zap trash: "~/Library/Preferences/com.samuelhe.Teleport.plist"

  caveats <<~EOS
    To simulate a physical iOS device, install pymobiledevice3:

      python3 -m pip install --upgrade pymobiledevice3
  EOS
end
