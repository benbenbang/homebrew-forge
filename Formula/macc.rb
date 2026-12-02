# typed: strict
# frozen_string_literal: true

# Include the custom download strategy
# Once bitbrew-dev/macc is public, drop this require and the `using:` lines below
require_relative "../scripts/github_prv_repo_download_strategy"

# Formula for macc - Multi-Agent Communication Center
class Macc < Formula
  desc "Multi-Agent Communication Center server, watcher and migrations"
  homepage "https://github.com/bitbrew-dev/macc"
  version "0.14.0"
  license "Elastic-2.0"

  # Platform-specific URLs using the custom download strategy
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/bitbrew-dev/macc/releases/download/v#{version}/macc_v#{version}_darwin_arm64.tar.gz",
        using: GitHubPrivateRepositoryReleaseDownloadStrategy
    sha256 "2f398a65b89e3ae0e3bd4f93ecfd8df147e6d10638dbb9d0d43a232e535c3ae0"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/bitbrew-dev/macc/releases/download/v#{version}/macc_v#{version}_darwin_amd64.tar.gz",
        using: GitHubPrivateRepositoryReleaseDownloadStrategy
    sha256 "2be51b469b33d62f95c68f39c457ecf9357d9b19e6a2af2e678a7ff5e1969e8b"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/bitbrew-dev/macc/releases/download/v#{version}/macc_v#{version}_linux_arm64.tar.gz",
        using: GitHubPrivateRepositoryReleaseDownloadStrategy
    sha256 "f208479a8f61e3f19019e28c709c492051b5e038d4386b7df4f355b5d1caeded"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/bitbrew-dev/macc/releases/download/v#{version}/macc_v#{version}_linux_amd64.tar.gz",
        using: GitHubPrivateRepositoryReleaseDownloadStrategy
    sha256 "81664b17f33df938249fbccdb083183685f092739cd707d05cf2211b8d37379f"
  end

  def install
    bin.install "macc", "macc-watch", "macc-migrate"
  end

  test do
    # Test that each binary runs and reports its version or help
    assert_match "Version: v#{version}", shell_output("#{bin}/macc --version 2>&1")
    assert_match "agent id to watch", shell_output("#{bin}/macc-watch --help 2>&1")
    assert_match "schema migrations", shell_output("#{bin}/macc-migrate --help 2>&1")
  end
end
