class PagiumCli < Formula
  desc "Agent-first CLI for Pagium vaults"
  homepage "https://pagium.app"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/inspirehub-labs/pagium/releases/download/v0.3.0/pagium-cli-aarch64-apple-darwin.tar.gz"
      sha256 "89952af6473086b4e3eb7062ab63b9546947813e6945ced074ea9724afe16db6"
    else
      url "https://github.com/inspirehub-labs/pagium/releases/download/v0.3.0/pagium-cli-x86_64-apple-darwin.tar.gz"
      sha256 "17a25971959851e17ad47be053fe88cdf0552c4ebd5a6165b836759dfe5b9c42"
    end
  end

  def install
    bin.install "pagium"
  end

  test do
    assert_match "binary", shell_output("#{bin}/pagium version")
  end
end
