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
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.10.0/popcraft-2.10.0-darwin-arm64.tar.gz"
      sha256 "f8ebd041871e9d5685c3c3c53c28794355a48625415bbdacbf3d4cdcd4fc3ccb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.10.0/popcraft-2.10.0-darwin-x64.tar.gz"
      sha256 "f1e55bf83a0f3321a8bebd515e729bd7588c556444f3d5f5aa917072bde81f60"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.10.0/popcraft-2.10.0-linux-arm64.tar.gz"
      sha256 "36e79e50d413fd24a1b3c73b16c1be66412bd9b662226e590eaa6ce2dce00037"
    end
    if Hardware::CPU.intel?
      url "https://github.com/getpopcraft/homebrew-popcraft/releases/download/v2.10.0/popcraft-2.10.0-linux-x64.tar.gz"
      sha256 "f2b3829619d720a00c21819788f7ae121d4fab7c8ca4ae6e7a6c4d0ad16b4fbe"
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
