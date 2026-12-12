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
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.5.0/popcraft-2.5.0-darwin-arm64.tar.gz"
      sha256 "990a5e9d1802b20299de25f41b3dd2f0de130b73d65645a700f263015ad6b025"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.5.0/popcraft-2.5.0-darwin-x64.tar.gz"
      sha256 "4e9c7b2568825390c9a05c857813457c6589cb435f9d3f1d5d8cf35285ecdbd4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.5.0/popcraft-2.5.0-linux-arm64.tar.gz"
      sha256 "e9ac8f19d30215fce60ec58222fb2a5bdde502fc431019153ae0a09029726db5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.5.0/popcraft-2.5.0-linux-x64.tar.gz"
      sha256 "2b91e6390ba868abba16b5272374ba6c707d0c86045503a2d4c31b98f4f5e636"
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
