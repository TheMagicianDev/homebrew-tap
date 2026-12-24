class Gem2obs < Formula
  desc "Fast parallel CLI to convert Gemini exported XML/HTML tags into Obsidian Markdown"
  homepage "https://github.com/TheMagicianDev/gem2obs"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TheMagicianDev/gem2obs/releases/download/v0.1.0/gem2obs-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "e52cfd5c9d7d3503d502bfb8ac7f46b4eb781b1d247fd8b3d33201d0c3487cc4"
    end

    on_intel do
      url "https://github.com/TheMagicianDev/gem2obs/releases/download/v0.1.0/gem2obs-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "202ced851418cb27389ad0a744f35d4cb33ef2ed0422faf3f9d9d9a9c193db17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TheMagicianDev/gem2obs/releases/download/v0.1.0/gem2obs-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1770ad29b64cfae8c8e528966b71094d7154af77ec66f87501ded0c7c52b0ab"
    end

    on_intel do
      url "https://github.com/TheMagicianDev/gem2obs/releases/download/v0.1.0/gem2obs-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f4df68605c2106cb78f9a36ebedc54c043a1508976dd888ab91fa7cf910e37b"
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
