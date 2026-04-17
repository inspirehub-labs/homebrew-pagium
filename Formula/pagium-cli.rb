# NOTE: The sha256 values below are placeholders until the first release
# (v0.3.0) is tagged and uploaded in Task 37 of the CLI implementation plan.
# After the release artifacts are published, replace:
#   "REPLACE_WITH_ARM_SHA_AFTER_FIRST_RELEASE"
#   "REPLACE_WITH_X86_SHA_AFTER_FIRST_RELEASE"
# with the actual sha256 sums of the uploaded tarballs.
class PagiumCli < Formula
  desc "Agent-first CLI for Pagium vaults"
  homepage "https://pagium.app"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/inspirehub-labs/pagium/releases/download/v0.3.0/pagium-cli-aarch64-apple-darwin.tar.gz"
      sha256 "REPLACE_WITH_ARM_SHA_AFTER_FIRST_RELEASE"
    else
      url "https://github.com/inspirehub-labs/pagium/releases/download/v0.3.0/pagium-cli-x86_64-apple-darwin.tar.gz"
      sha256 "REPLACE_WITH_X86_SHA_AFTER_FIRST_RELEASE"
    end
  end

  def install
    bin.install "pagium"
  end

  test do
    assert_match "binary", shell_output("#{bin}/pagium version")
  end
end
