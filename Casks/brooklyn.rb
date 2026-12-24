# typed: strict
# frozen_string_literal: true

cask "brooklyn" do
  version "2.2.0"
  sha256 "5bef42867ac12344861fe75372f07706cd4fee547f94e72f6d73ae4166ba8120"

  url "https://github.com/benbenbang/Brooklyn/releases/download/#{version}/Brooklyn.saver.zip"
  name "Brooklyn"
  desc "Screen saver inspired by the Apple Special Event of October 2018"
  homepage "https://github.com/benbenbang/Brooklyn"

  depends_on macos: :sonoma

  screen_saver "Brooklyn.saver"

  # The bundle identifier keeps the upstream typo (oedrommcarrasco) so existing
  # preferences survive. Sonoma+ stores them in the legacyScreenSaver container.
  zap trash: [
    "~/Library/Containers/com.apple.ScreenSaver.Engine.legacyScreenSaver/Data/Library/Preferences/ByHost/oedrommcarrasco.brooklyn.*.plist",
    "~/Library/Preferences/ByHost/oedrommcarrasco.brooklyn.*.plist",
  ]
end
