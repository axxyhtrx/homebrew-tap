class Lado < Formula
  desc "Side-by-side diff of two files with changed words highlighted"
  homepage "https://github.com/axxyhtrx/lado"
  license "MIT"

  # One universal binary serves both architectures.
  on_macos do
    on_arm do
      url "https://github.com/axxyhtrx/lado/releases/download/v0.2.0/lado-macos-universal.tar.gz"
      sha256 "45c4e4eb9e45451c990f0370f28db554c1d91a797e28e9bb132c76eec811ee9c"
    end
    on_intel do
      url "https://github.com/axxyhtrx/lado/releases/download/v0.2.0/lado-macos-universal.tar.gz"
      sha256 "45c4e4eb9e45451c990f0370f28db554c1d91a797e28e9bb132c76eec811ee9c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/axxyhtrx/lado/releases/download/v0.2.0/lado-linux-x86_64.tar.gz"
      sha256 "a52c18f14dfa471ae504072d4395d8a0786adf0f13dd08b69890545ee4bf98cd"
    end
    on_arm do
      url "https://github.com/axxyhtrx/lado/releases/download/v0.2.0/lado-linux-aarch64.tar.gz"
      sha256 "cdcf9eaef2032368e02cc3ec08ef651cb107fedd62006375ee419605179e3b0f"
    end
  end

  def install
    bin.install "lado"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lado --version")
  end
end
