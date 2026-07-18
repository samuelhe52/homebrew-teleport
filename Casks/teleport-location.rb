cask "teleport-location" do
  version "0.4.1"
  sha256 "7bb6ad3d1c8b0cb9d120907f0d153f7f0bd29bcfdf6a1c23aaa710bed7c11c42"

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
