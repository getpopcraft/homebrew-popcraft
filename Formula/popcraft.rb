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
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.6.0/popcraft-2.6.0-darwin-arm64.tar.gz"
      sha256 "105208d129c698798670632272104fe3cd3def4e5563fa1e6dd1fa1131158545"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.6.0/popcraft-2.6.0-darwin-x64.tar.gz"
      sha256 "29a4842cc012d5f7d1ee9d63bb5efddd5484324b6f156e6b1bf287f5b8194ed9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.6.0/popcraft-2.6.0-linux-arm64.tar.gz"
      sha256 "04b120ab8f30ef8c09c06c41458c778a7440df44f7824d4747fde8ec90b6039f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.6.0/popcraft-2.6.0-linux-x64.tar.gz"
      sha256 "81c811dc73b23ae8c58054c0b5e247941f7191cd321cd1976d0b00af8e6d5587"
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
