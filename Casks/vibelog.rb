# typed: strict
# frozen_string_literal: true

# Include the custom download strategy for private GitHub release assets.
# On `brew upgrade`, Homebrew copies this cask file alone into the Caskroom
# receipt (without the sibling scripts/ dir) and loads it to run the old
# version's uninstall — so require_relative fails there with a LoadError.
# Fall back to a stub so the receipt still loads: uninstall never downloads,
# it only quits and removes the app.
begin
  require_relative "../scripts/github_prv_repo_download_strategy"
rescue LoadError
  require "download_strategy"
  unless defined?(GitHubPrivateRepositoryReleaseDownloadStrategy)
    GitHubPrivateRepositoryReleaseDownloadStrategy = Class.new(CurlDownloadStrategy)
  end
end

cask "vibelog" do
  version "1.8.0"
  sha256 "af9e3aeb280cf8dfc604fd56f36f0a5fd4875be2939411e1a08b0e4f06082225"

  url "https://github.com/benbenbang/vibelog/releases/download/#{version}/vibelog_#{version}_universal.dmg",
      using: GitHubPrivateRepositoryReleaseDownloadStrategy
  name "vibelog"
  desc "Native app for reading Claude Code and Codex session logs"
  homepage "https://github.com/benbenbang/vibelog"

  depends_on macos: :big_sur

  app "vibelog.app"
  # Terminal command `vibelog`: the launcher bundled in the app (`open -a`, so it
  # brings an open window forward instead of starting a second copy).
  binary "#{appdir}/vibelog.app/Contents/Resources/vibelog"

  # The bundle identifier stayed dev.bitbrew.cclog through the vibelog rebrand,
  # so existing installs keep their settings.
  uninstall quit: "dev.bitbrew.cclog"

  zap trash: [
    "~/.local/bin/vibelog",
    "~/Library/Application Support/dev.bitbrew.cclog",
    "~/Library/Caches/dev.bitbrew.cclog",
    "~/Library/Preferences/dev.bitbrew.cclog.plist",
    "~/Library/Saved Application State/dev.bitbrew.cclog.savedState",
    "~/Library/WebKit/dev.bitbrew.cclog",
  ]
end
