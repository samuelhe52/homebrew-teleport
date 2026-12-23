cask "teleport-location" do
  version "0.5.1"
  sha256 "e2fce2be5dce82b82be6d3f4f908b745843aac84d8ecdd7c68490171052da95e"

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
