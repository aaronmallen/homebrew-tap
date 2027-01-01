class Tntop < Formula
  desc "Terminal monitor for the resources and apps of a TrueNAS server"
  homepage "https://aaronmallen.dev/aaron/tntop"
  license "AGPL-3.0-or-later"

  livecheck do
    url "https://aaronmallen.dev/aaron/tntop.git"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://aaronmallen.dev/aaron/tntop/releases/download/0.3.0/tntop-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "d28c7baeb5a5f1de9014ab3b8ebcbfc2e60a1cfe345e20ac135c0b203dd4753a"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://aaronmallen.dev/aaron/tntop/releases/download/0.3.0/tntop-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fbdfa35fa90cc89e962a99f1cd3baeeb8d29a649d6a72c1c7cf32558ee279577"
    end
  end

  def install
    bin.install "tntop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tntop --version")
  end
end
