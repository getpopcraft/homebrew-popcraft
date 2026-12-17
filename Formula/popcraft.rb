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
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.7.0/popcraft-2.7.0-darwin-arm64.tar.gz"
      sha256 "d4160cceebff1d95c46c6d552bc4d8f7624577536efd8fa248e30c0329db628c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.7.0/popcraft-2.7.0-darwin-x64.tar.gz"
      sha256 "5a0bc6bf862b2f313a376089ec4192f312cc40ac674c93d146a959d7715bb5df"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.7.0/popcraft-2.7.0-linux-arm64.tar.gz"
      sha256 "5777c2d93022e980efb4dfb206303031ec3a1bb650122f0c31d8414914423a39"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.7.0/popcraft-2.7.0-linux-x64.tar.gz"
      sha256 "fde5d5b0f895c0ff90855cde63d932a0da49d306b20041acf180371addc70632"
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
