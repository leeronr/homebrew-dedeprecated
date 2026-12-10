cask "about-this-hack" do
  version "3.2.1"
  sha256 "9b8bda1c2bcfa09f3f377d3e22e807fc36f96e542935e40df7422e3b19615dee"

  url "https://github.com/2009-Nissan-Cube/About-This-Hack/releases/download/#{version}/About.This.Hack.dmg"
  name "About This Hack"
  desc "Brings back the beloved classic 'About This Mａc' interface"
  homepage "https://github.com/2009-Nissan-Cube/About-This-Hack"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "About This Hack.app"
end
