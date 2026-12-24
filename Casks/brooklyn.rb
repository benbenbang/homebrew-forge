# typed: strict
# frozen_string_literal: true

cask "brooklyn" do
  version "2.2.1"
  sha256 "902d6e020960efffa037870c08bac5ad7cc7e44a62d65fbcb08045514f384fdd"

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
