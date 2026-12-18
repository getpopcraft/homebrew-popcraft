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
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.9.0/popcraft-2.9.0-darwin-arm64.tar.gz"
      sha256 "a7aa5833f4d1762bc9a9ab3294bab1cc5f0b4366792f093c7a38037df883d1ba"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.9.0/popcraft-2.9.0-darwin-x64.tar.gz"
      sha256 "1a548bc7e6cefac3f9920af5b5379c598189f00ab4a8b11f24f9fe860acb0377"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.9.0/popcraft-2.9.0-linux-arm64.tar.gz"
      sha256 "e9dd167ca87671c8d1574ed16b5ba437f52a7647b74ff66bacabe17fa4330e90"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.9.0/popcraft-2.9.0-linux-x64.tar.gz"
      sha256 "afd9d8e7b3521ef8879dc30674c3afcbf3de9e805fb3b7995fbf5fa4b878bc2e"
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
