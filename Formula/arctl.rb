# typed: strict
# frozen_string_literal: true

# Include the custom download strategy
require_relative "../scripts/github_prv_repo_download_strategy"

# Formula for areo - arctl cli
class Arctl < Formula
  desc "Arctl manage the complete lifecycle of the Airflow Helm deployment on a local k3d cluster"
  homepage "https://github.com/benbenbang/areo"
  version "2.7.0"
  license "Proprietary"

  # Platform-specific URLs using the custom download strategy
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/benbenbang/areo/releases/download/#{version}/arctl-darwin-arm64",
        using: GitHubPrivateRepositoryReleaseDownloadStrategy
    sha256 "3fd3069d1127e2095f2369830ae34ccd0b8527607b4a7e2b76f451e8199c7621"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/benbenbang/areo/releases/download/#{version}/arctl-darwin-amd64",
        using: GitHubPrivateRepositoryReleaseDownloadStrategy
    sha256 "5ca331bcd64d170413c34c15ce756044b128d66ef75a8fc6a8305285128266c7"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/benbenbang/areo/releases/download/#{version}/arctl-linux-arm64",
        using: GitHubPrivateRepositoryReleaseDownloadStrategy
    sha256 "0e1c4e210593b76ee3644af1b59fc075cfdb9da86a298b2ea4d348e3bf662c9e"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/benbenbang/areo/releases/download/#{version}/arctl-linux-amd64",
        using: GitHubPrivateRepositoryReleaseDownloadStrategy
    sha256 "8bf630283b24596babce78dd333d7cb1b27c0999f32b8963df8273fe750ced0f"
  end

  def install
    # Since we're downloading the binary directly, we need to handle it properly
    # The cached_download gives us the path to the downloaded file
    binary_path = cached_download

    # Make it executable
    chmod 0755, binary_path

    # Install the binary
    bin.install binary_path => "arctl"
  end

  test do
    # Test that the binary runs and shows help
    assert_match "arctl", shell_output("#{bin}/arctl --help")
  end
end
