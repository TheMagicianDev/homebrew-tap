class Gem2obs < Formula
  desc "Fast parallel CLI to convert Gemini exported XML/HTML tags into Obsidian Markdown"
  homepage "https://github.com/TheMagicianDev/gem2obs"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TheMagicianDev/gem2obs/releases/download/v0.1.0/gem2obs-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "9992ac1182242526f31e52d4fb4a24d61875e69e053b9b2edc86541942c4e8d5"
    end

    on_intel do
      url "https://github.com/TheMagicianDev/gem2obs/releases/download/v0.1.0/gem2obs-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "e894a8b0410f8d856e70d87678967e201a9143f8c7f666650e26cc78bcc07347"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TheMagicianDev/gem2obs/releases/download/v0.1.0/gem2obs-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ecc4f6a56f5ea987ebec3f390f8d8bb4bbcf29126e047f06728fa3a8f01c5a89"
    end

    on_intel do
      url "https://github.com/TheMagicianDev/gem2obs/releases/download/v0.1.0/gem2obs-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f01d4fd240ea18ae9f1ff29ee2a049ea934f316361dbd46a7708940dd2d6185"
    end
  end

  def install
    bin.install "gem2obs"
  end

  def caveats
    <<~EOS
      Get started:
        gem2obs --dry-run --diff "notes/*.md"
        gem2obs --help

      Documentation:
        https://github.com/TheMagicianDev/gem2obs
    EOS
  end

  test do
    assert_match "Convert Gemini exported XML/HTML tags", shell_output("#{bin}/gem2obs --help")
  end
end
