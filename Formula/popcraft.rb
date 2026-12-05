# typed: false
# frozen_string_literal: true

# The `popcraft` command line: one executable with the design kit inside (compiled with bun), no Node needed.
# npm has the same CLI as @popcraft/cli. Written by .github/workflows/update-formulas.yml; don't edit by hand.
class Popcraft < Formula
  desc "Command-line for PopCraft: edit .popcraft files, call the API, publish plugins"
  homepage "https://popcraft.app/docs/api/cli"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.2.4/popcraft-2.2.4-darwin-arm64.tar.gz"
      sha256 "11fa41712ffc7ef8dffc16bb1683338e8ad6cb43c17ec5d9072b2e78948bcd7c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.2.4/popcraft-2.2.4-darwin-x64.tar.gz"
      sha256 "8b51a058bca3c07546347f900b361b0d7d5f115e6d0343debb4c62e135f4fd3f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.2.4/popcraft-2.2.4-linux-arm64.tar.gz"
      sha256 "5b474ca353cf6f4392708f9aed463623fddc19ea9884203089aca2a08d5f9749"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.2.4/popcraft-2.2.4-linux-x64.tar.gz"
      sha256 "77ddc77de508e020419740fb9f080ecd3e5dc2abe2f3b57ae67a8dc38da645a2"
    end
  end

  def install
    bin.install "popcraft"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/popcraft --version").strip
    system bin/"popcraft", "new", testpath/"t.popcraft", "--name", "Test"
    assert_path_exists testpath/"t.popcraft"
  end
end
