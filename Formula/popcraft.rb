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
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.3.0/popcraft-2.3.0-darwin-arm64.tar.gz"
      sha256 "958f3659ec3dda0a20256f5be64614d45e9450524bb12aa099460bac79cba2b3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.3.0/popcraft-2.3.0-darwin-x64.tar.gz"
      sha256 "2c5d875236e4bc13177e61b9907b591881d945902b882178e1e0b5cba28e9087"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.3.0/popcraft-2.3.0-linux-arm64.tar.gz"
      sha256 "bf5578f3a3be86ee0d7b03acc1f0dc23064c232096119a5ed9f014b088492298"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.3.0/popcraft-2.3.0-linux-x64.tar.gz"
      sha256 "9b1604adb6fbeff06683d0c98bc18c8dba5171fc363214c32e9e45c568e0dcc7"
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
