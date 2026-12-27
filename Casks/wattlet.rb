# Written by Wattlet's `make release` from release/wattlet.rb.in in the Wattlet
# source; change that file, not this one.
cask "wattlet" do
  version "0.1.1"
  sha256 "142abca0dd6254b221bad8e868a85a772b5a14abd924f5d941ae99cb3aad5916"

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
