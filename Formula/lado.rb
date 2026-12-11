class Lado < Formula
  desc "Side-by-side diff of two files with changed words highlighted"
  homepage "https://github.com/axxyhtrx/lado"
  license "MIT"

  # One universal binary serves both architectures.
  on_macos do
    on_arm do
      url "https://github.com/axxyhtrx/lado/releases/download/v0.2.2/lado-macos-universal.tar.gz"
      sha256 "64e156e5c684ea6f1e1ae564bc92c2b0fec6ed3951958fff4cc742de0133e6bb"
    end
    on_intel do
      url "https://github.com/axxyhtrx/lado/releases/download/v0.2.2/lado-macos-universal.tar.gz"
      sha256 "64e156e5c684ea6f1e1ae564bc92c2b0fec6ed3951958fff4cc742de0133e6bb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/axxyhtrx/lado/releases/download/v0.2.2/lado-linux-x86_64.tar.gz"
      sha256 "db60be6a531949b1c0efcfcd3452be98b00542079e328ea063d5839a11dbb643"
    end
    on_arm do
      url "https://github.com/axxyhtrx/lado/releases/download/v0.2.2/lado-linux-aarch64.tar.gz"
      sha256 "0ac6a4414b32641d456d3946031bfc4df377c5a9c9355c1cfb129365fc29d417"
    end
  end

  def install
    bin.install "lado"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lado --version")
  end
end
