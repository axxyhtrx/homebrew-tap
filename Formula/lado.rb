class Lado < Formula
  desc "Side-by-side diff of two files with changed words highlighted"
  homepage "https://github.com/axxyhtrx/lado"
  license "MIT"

  # One universal binary serves both architectures.
  on_macos do
    on_arm do
      url "https://github.com/axxyhtrx/lado/releases/download/v0.2.1/lado-macos-universal.tar.gz"
      sha256 "f7823faa04e6281c87e847aeb84f02010938820b15aae9b02df20f7ead752980"
    end
    on_intel do
      url "https://github.com/axxyhtrx/lado/releases/download/v0.2.1/lado-macos-universal.tar.gz"
      sha256 "f7823faa04e6281c87e847aeb84f02010938820b15aae9b02df20f7ead752980"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/axxyhtrx/lado/releases/download/v0.2.1/lado-linux-x86_64.tar.gz"
      sha256 "aacdb722c9c84ce9207579616b6e5655591b74ed2f4aeaa1676a60f0a911fef2"
    end
    on_arm do
      url "https://github.com/axxyhtrx/lado/releases/download/v0.2.1/lado-linux-aarch64.tar.gz"
      sha256 "1eebda12f3bdcd828407fddbeab87f408f51d59fac2f67d546820a2e874a8a14"
    end
  end

  def install
    bin.install "lado"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lado --version")
  end
end
