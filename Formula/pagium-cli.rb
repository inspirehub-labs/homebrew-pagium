class PagiumCli < Formula
  desc "Agent-first CLI for Pagium vaults"
  homepage "https://pagium.app"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/inspirehub-labs/pagium/releases/download/v0.4.0/pagium-cli-aarch64-apple-darwin.tar.gz"
      sha256 "733786588a722ee5373b54e76b4568382aa7b526582e65f452b2f18a6861ac43"
    else
      url "https://github.com/inspirehub-labs/pagium/releases/download/v0.4.0/pagium-cli-x86_64-apple-darwin.tar.gz"
      sha256 "ea8affbd47e39e9fc237c9adfcabf56f210442e28cd022bc5e0cdb340d7d8136"
    end
  end

  def install
    bin.install "pagium"
  end

  test do
    assert_match "binary", shell_output("#{bin}/pagium version")
  end
end
