class Lado < Formula
  desc "Side-by-side diff of two files with changed words highlighted"
  homepage "https://github.com/axxyhtrx/lado"
  version "0.1.0"
  license "MIT"

  # One universal binary serves both architectures.
  on_macos do
    on_arm do
      url "https://github.com/axxyhtrx/lado/releases/download/v0.1.0/lado-macos-universal.tar.gz"
      sha256 "0c56f6c4d894b7f8dc8cd80bdd0963924a392e8de99579aa860cc042a2ea86a9"
    end
    on_intel do
      url "https://github.com/axxyhtrx/lado/releases/download/v0.1.0/lado-macos-universal.tar.gz"
      sha256 "0c56f6c4d894b7f8dc8cd80bdd0963924a392e8de99579aa860cc042a2ea86a9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/axxyhtrx/lado/releases/download/v0.1.0/lado-linux-x86_64.tar.gz"
      sha256 "286f0f99d97ea19a47dea5187a78ab3a0083c23949a2fb39659d843421c1f0ee"
    end
    on_arm do
      url "https://github.com/axxyhtrx/lado/releases/download/v0.1.0/lado-linux-aarch64.tar.gz"
      sha256 "33006f6e4fd5d2c4f9c8aa4335a11ebc1fd9c588c0c3be16f6797de32039886f"
    end
  end

  def install
    bin.install "lado"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lado --version")
  end
end
