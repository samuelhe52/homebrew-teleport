# Homebrew Cask for Teleport

Install [Teleport](https://github.com/samuelhe52/Teleport), a native macOS app
for simulating iOS device locations.

```sh
brew tap samuelhe52/teleport
brew trust --cask samuelhe52/teleport/teleport
brew install --cask samuelhe52/teleport/teleport
```

Homebrew requires the explicit trust step before it loads a cask from a custom
tap. The fully qualified cask name avoids Homebrew's unrelated `teleport-suite`
cask.

For a `Brewfile`:

```ruby
tap "samuelhe52/teleport"
cask "samuelhe52/teleport/teleport"
```

For physical-device simulation, Teleport also requires Xcode, Developer Mode on
the iPhone, and `pymobiledevice3 >= 5.0`.
