class Agyp < Formula
  desc "Run multiple isolated Antigravity CLI (agy) profiles side by side"
  homepage "https://github.com/TheMagicianDev/agyp"
  # TODO: Move/push tag v0.0.1 in TheMagicianDev/agyp, then replace sha256 with the tarball checksum.
  url "https://github.com/TheMagicianDev/agyp/archive/refs/tags/v0.0.1.tar.gz"
  sha256 "7c9152afb7ab570a130f832c3ea3440dba0037af8dec12f77a72c1832d2ac94e"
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
