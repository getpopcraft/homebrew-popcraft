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
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.8.1/popcraft-2.8.1-darwin-arm64.tar.gz"
      sha256 "b743eb6951c5038f86bc5dc09e81d8d7e87c62717aad6feade62c3b3cb904968"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.8.1/popcraft-2.8.1-darwin-x64.tar.gz"
      sha256 "7ac47ad7029af682492e4f6e0412132c28dc2a62f1d5ecad49d6da33aec43467"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.8.1/popcraft-2.8.1-linux-arm64.tar.gz"
      sha256 "55072b54165ce33cc5428c7dc5e4e9c68de6ccebdb7919bdcd79e75b193271fa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.8.1/popcraft-2.8.1-linux-x64.tar.gz"
      sha256 "513694e38578483ff23ebea079cf0db7c0d9653676eb5757471e7c73b09774f8"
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
