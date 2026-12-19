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
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.10.1/popcraft-2.10.1-darwin-arm64.tar.gz"
      sha256 "2a166a0b83a8bb6954eda513853cb3be6e1426ce6912ea6ecf3b340004ad0402"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.10.1/popcraft-2.10.1-darwin-x64.tar.gz"
      sha256 "931441875a63ed305dfbdfc47b00d0c8e675264e69ea298b9041cbfbebdf2837"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.10.1/popcraft-2.10.1-linux-arm64.tar.gz"
      sha256 "ba1747add147328eab5d95f4068e079f3b54518550f8e6e156ef9154b500d0a5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.10.1/popcraft-2.10.1-linux-x64.tar.gz"
      sha256 "072860a5c56554e50dcbb7c6dd27b97e954c32288b37942335b46f3521069478"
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
