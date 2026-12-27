# Written by Wattlet's `make release` from release/wattlet.rb.in in the Wattlet
# source; change that file, not this one.
cask "wattlet" do
  version "0.1.0"
  sha256 "30df585a056020f6a1f1174bcac869c5d2c34e3d263838830d0bfa3d2b3de743"

  url "https://github.com/qrux/homebrew-tap/releases/download/wattlet-v#{version}/Wattlet-#{version}.zip"
  name "Wattlet"
  desc "Menu bar item showing the charger's wattage"
  homepage "https://github.com/qrux/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Wattlet.app"

  uninstall quit: "ai.treeflow.wattlet"

  zap trash: "~/Library/Preferences/ai.treeflow.wattlet.plist"
end
