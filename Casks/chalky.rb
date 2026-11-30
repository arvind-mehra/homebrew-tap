# Homebrew cask for Chalky. scripts/release.sh fills in version and sha256 → dist/chalky.rb.
# Publish: put the generated dist/chalky.rb in the tap repo
# arvind-mehra/homebrew-tap under Casks/chalky.rb. Users install with:  brew install --cask arvind-mehra/tap/chalky
cask "chalky" do
  version "0.1.1"
  sha256 "56eccabef136044a04acbd510dd7b6e021ec8f8f5ac54480fce3bb5e8c566fef"

  url "https://github.com/arvind-mehra/chalky/releases/download/v#{version}/Chalky-#{version}.zip"
  name "Chalky"
  desc "Floating chalkboard in the menu bar, with a time-lapse Rewind of every board"
  homepage "https://github.com/arvind-mehra/chalky"

  depends_on macos: :sonoma

  app "Chalky.app"

  zap trash: [
    "~/Library/Application Support/Chalky",
    "~/Library/Preferences/local.chalky.plist",
  ]
end
