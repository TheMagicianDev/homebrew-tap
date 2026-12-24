class Gem2obs < Formula
  desc "Fast parallel CLI to convert Gemini exported XML/HTML tags into Obsidian Markdown"
  homepage "https://github.com/TheMagicianDev/gem2obs"
  version "0.1.0"
  license "MIT"

  # TODO: Push tag v0.1.0 in TheMagicianDev/gem2obs; release workflow will update URLs and sha256 values.
  on_macos do
    on_arm do
      url "https://github.com/TheMagicianDev/gem2obs/releases/download/v0.1.0/gem2obs-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "REPLACE_WITH_AARCH64_APPLE_DARWIN_SHA256"
    end

    on_intel do
      url "https://github.com/TheMagicianDev/gem2obs/releases/download/v0.1.0/gem2obs-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "REPLACE_WITH_X86_64_APPLE_DARWIN_SHA256"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TheMagicianDev/gem2obs/releases/download/v0.1.0/gem2obs-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "REPLACE_WITH_AARCH64_UNKNOWN_LINUX_GNU_SHA256"
    end

    on_intel do
      url "https://github.com/TheMagicianDev/gem2obs/releases/download/v0.1.0/gem2obs-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "REPLACE_WITH_X86_64_UNKNOWN_LINUX_GNU_SHA256"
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
