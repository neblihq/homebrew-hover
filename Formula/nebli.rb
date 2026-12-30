# This file is the SOURCE TEMPLATE. The rendered formula is committed to
# neblihq/homebrew-hover:Formula/nebli.rb by the "Homebrew bump" step in
# .github/workflows/release.yml on each prod-v* tag push. The tap repo is named
# `homebrew-hover` so `brew tap neblihq/hover` resolves it with no explicit URL.
#
# Binaries are served from S3/CloudFront (downloads.nebli.ai/cli/...),
# NOT GitHub releases — the tap repo holds ONLY this formula now.
class Nebli < Formula
  desc "Drone relay CLI for Nebli"
  homepage "https://nebli.ai"
  version "1.10.1"

  on_macos do
    # The darwin binaries need macOS 14 (their minos): brew stops on an older
    # Mac instead of installing a binary that will not load.
    depends_on macos: :sonoma

    on_arm do
      url "https://downloads.nebli.ai/cli/versions/v#{version}/nebli-darwin-arm64.tar.gz"
      sha256 "208210d0e5f9d5bcaf41a194d1a0eb0ecb8894e2fc6f272e46b79d5cfe5250f5"
    end

    on_intel do
      url "https://downloads.nebli.ai/cli/versions/v#{version}/nebli-darwin-amd64.tar.gz"
      sha256 "d650a70ca15f8ee7a9b7036a97297eae01b10b650cce89906e34224977f6455e"
    end
  end

  on_linux do
    on_intel do
      url "https://downloads.nebli.ai/cli/versions/v#{version}/nebli-linux-amd64.tar.gz"
      sha256 "4757a6ccdefc2c2c8de87fdbe1603703105a67680d012940f4fcb8429e94b52f"
    end

    on_arm do
      url "https://downloads.nebli.ai/cli/versions/v#{version}/nebli-linux-arm64.tar.gz"
      sha256 "c787f3a6e8f6c06b53f54e359ddaad377b05723ff6e9688e99407a79383c8cb1"
    end
  end

  def install
    bin.install "nebli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nebli --version")
  end
end
