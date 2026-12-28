# typed: strict
# frozen_string_literal: true

# Include the custom download strategy
require_relative "../scripts/github_prv_repo_download_strategy"

# Formula for rigup (installs the rig binary) - Project configuration generator
class Rigup < Formula
  desc "Project configuration generator for development workflows"
  homepage "https://github.com/benbenbang/rigup"
  version "3.1.0"
  license "Proprietary"

  # Platform-specific URLs using the custom download strategy
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/benbenbang/rigup/releases/download/v#{version}/rig-darwin-arm64",
        using: GitHubPrivateRepositoryReleaseDownloadStrategy
    sha256 "6d02d44a033b5e296684382be60188fa05301b001d92e4b37c25c3e291246267"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/benbenbang/rigup/releases/download/v#{version}/rig-darwin-amd64",
        using: GitHubPrivateRepositoryReleaseDownloadStrategy
    sha256 "5094db2003b61504927cf943e514474f137c53276384806ba9d1f823a2db6eb4"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/benbenbang/rigup/releases/download/v#{version}/rig-linux-arm64",
        using: GitHubPrivateRepositoryReleaseDownloadStrategy
    sha256 "decb279e20e8f97f7f56e566c8f40b0e133a10ecea29967eb7569c06c4c7577a"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/benbenbang/rigup/releases/download/v#{version}/rig-linux-amd64",
        using: GitHubPrivateRepositoryReleaseDownloadStrategy
    sha256 "f0e0ad02e8a12bcd16ba4537123c1ea61ba3906e28b4161e68ef381dc66fa222"
  end

  def install
    # Since we're downloading the binary directly, we need to handle it properly
    # The cached_download gives us the path to the downloaded file
    binary_path = cached_download

    # Make it executable
    chmod 0755, binary_path

    # Install the binary
    bin.install binary_path => "rig"
  end

  test do
    # Test that the binary runs and shows help
    assert_match "rig", shell_output("#{bin}/rig --help")
  end
end
