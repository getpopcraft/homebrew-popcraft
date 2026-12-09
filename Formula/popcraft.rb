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
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.4.1/popcraft-2.4.1-darwin-arm64.tar.gz"
      sha256 "ca6525db8accbc87715225814a9fcf895796540ea6b833ea83d46f33f30fc287"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.4.1/popcraft-2.4.1-darwin-x64.tar.gz"
      sha256 "ec20017a8556b9e7ad50824044c51a8eaff5d2f5d794891bcb427f9137720125"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.4.1/popcraft-2.4.1-linux-arm64.tar.gz"
      sha256 "81a37b4c9f1126eef17854753e8d09c1ad9514d341a4ab187706134d8752d925"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.4.1/popcraft-2.4.1-linux-x64.tar.gz"
      sha256 "b2109f614b46b8bed1ae6186d806ff2fc3122f7ba6cf72ca417fc8d7b07876ff"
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
