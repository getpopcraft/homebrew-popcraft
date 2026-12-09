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
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.4.2/popcraft-2.4.2-darwin-arm64.tar.gz"
      sha256 "29b8963f0961b22497e59fed6ac020c1e40a683813682c26f8b651598b366f7e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.4.2/popcraft-2.4.2-darwin-x64.tar.gz"
      sha256 "cb803b04026b4d06977a90a8398724e57de1c2b7efb57314cc97331ce1f1a43b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.4.2/popcraft-2.4.2-linux-arm64.tar.gz"
      sha256 "cbebb2470da0481d0406d28208ee9f78477eb2cb0d5d718aff43bbe465f01e96"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.4.2/popcraft-2.4.2-linux-x64.tar.gz"
      sha256 "7c43d01948d86a8e3ad1a6c1ade5478834503b81e58b59b69a65e9dcceb80c4f"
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
