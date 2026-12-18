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
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.8.0/popcraft-2.8.0-darwin-arm64.tar.gz"
      sha256 "9de4eccbdaa574047cd590a3198bbb8be7469620f79dcc7f1252d7d9becdc010"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.8.0/popcraft-2.8.0-darwin-x64.tar.gz"
      sha256 "43d2c58f578a56ef420591b50dfb0136ee4c6c9460647c345c4c7ff13d78a513"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.8.0/popcraft-2.8.0-linux-arm64.tar.gz"
      sha256 "fa89f9f75b890cbddc3a86e2cec3cf06737f3e0407320e36f21365c2e1272d71"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.8.0/popcraft-2.8.0-linux-x64.tar.gz"
      sha256 "d803d4587a367d37387e1b213da88a348e0c3ce8d660f385496dc71cb43c27e7"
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
