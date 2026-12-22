class Agyp < Formula
  desc "Run multiple isolated Antigravity CLI (agy) profiles side by side"
  homepage "https://github.com/TheMagicianDev/agyp"
  # TODO: Tag v0.1.0 in TheMagicianDev/agyp, then replace sha256 with the tarball checksum.
  url "https://github.com/TheMagicianDev/agyp/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "REPLACE_WITH_RELEASE_TARBALL_SHA256"
  license "MIT"

  def install
    bin.install "agyp"
  end

  def caveats
    <<~EOS
      Get started:
        agyp init work
        agyp --help

      Documentation:
        https://github.com/TheMagicianDev/agyp
    EOS
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/agyp --help")
  end
end
