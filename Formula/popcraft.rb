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
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.4.0/popcraft-2.4.0-darwin-arm64.tar.gz"
      sha256 "b489de29dedf3ae6956af69b95ef0f32daaeb2988bffb25991806f8b400feb14"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.4.0/popcraft-2.4.0-darwin-x64.tar.gz"
      sha256 "8481c3d5b8840152bcc81215a8c06f4ef9d1edaf74ac6a5d29d933fd55cd0c19"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.4.0/popcraft-2.4.0-linux-arm64.tar.gz"
      sha256 "0daf7d3413a7aae914a1cce133d509b359d244f7f5a46ce9162a00809e484fe8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.4.0/popcraft-2.4.0-linux-x64.tar.gz"
      sha256 "835944802c341a6b6b96ad222b037e53182dc620c0216a42106eae33de1f58b2"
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
