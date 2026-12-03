cask "knovum" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.0"
  sha256 arm:   "efbdb2de6d7a266b44b48ba895eef283bc4c825b43d4a0e5c27edebfc8cb2e07",
         intel: "1b3df0eca78b7d83dd76e1eda3360672ed54888198fba3ff7baad3d3394ebaf3"

  url "https://github.com/madebyzan/knovum/releases/download/v#{version}/Knovum_#{version}_#{arch}.dmg"
  name "Knovum"
  desc "Local-first AI knowledge workspace — connect what you know, create what's next"
  homepage "https://github.com/madebyzan/knovum"

  livecheck do
    url "https://github.com/madebyzan/knovum/releases/latest"
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Knovum.app"
end
