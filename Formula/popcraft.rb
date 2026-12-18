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
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.7.1/popcraft-2.7.1-darwin-arm64.tar.gz"
      sha256 "5cf2011a3b8ec4d115760b8cbd48040f6da06c46cd2a04fae6d2e5fb59c88626"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.7.1/popcraft-2.7.1-darwin-x64.tar.gz"
      sha256 "360260e4f3a90af7b0b4b5ed75dac5f1bad7481df3e865fd5c6b1ebe47c84ba2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.7.1/popcraft-2.7.1-linux-arm64.tar.gz"
      sha256 "27cc0ba879614dab5775a3c68230ce079fa174ba2c3fd0972de7716b45d97787"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.7.1/popcraft-2.7.1-linux-x64.tar.gz"
      sha256 "8df353637a1ab4cd2e3445815e6b6e3d57dfbbfbf7070d996df44dae129e5c81"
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
