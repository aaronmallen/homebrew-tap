class MakoAgent < Formula
  desc "Sends the stats of a host to the Mako app"
  homepage "https://mako.aaronmallen.dev/"
  license "AGPL-3.0-or-later"

  livecheck do
    url "https://aaronmallen.dev/aaron/mako.git"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://aaronmallen.dev/aaron/mako/releases/download/26.12.4/mako-agent-26.12.4-aarch64-apple-darwin.tar.gz"
      sha256 "b4638a22baf5adc9b2a2c9cff7183c38f573c8e10184524f5dc9a97fc3fb7f45"
    end

    on_intel do
      url "https://aaronmallen.dev/aaron/mako/releases/download/26.12.4/mako-agent-26.12.4-x86_64-apple-darwin.tar.gz"
      sha256 "954401a0c54c85cd037da863ba4b6741216b3f7a6a269b51a3bdcd115a0cedae"
    end
  end

  on_linux do
    on_arm do
      url "https://aaronmallen.dev/aaron/mako/releases/download/26.12.4/mako-agent-26.12.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f5719d604d449333f91aab214ec5dc0baefae652d311920bb2c9a831687138f2"
    end

    on_intel do
      url "https://aaronmallen.dev/aaron/mako/releases/download/26.12.4/mako-agent-26.12.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d336f9793b26c1fc37e11f354c9a7047187157de09efd847712763006a7bf400"
    end
  end

  def install
    bin.install "mako-agent"
  end

  def caveats
    <<~EOS
      Anyone who can reach port 7332 can read the stats of this host, its software and its open ports.
      Keep that port on a network you trust.

      Homebrew updates this agent, so it refuses the order to update from Mako. Do not run
      "mako-agent update". Use "brew upgrade mako-agent", then "brew services restart mako-agent".

      If you installed the agent with the script from mako.aaronmallen.dev, take that one out first.
      Both use port 7332.
    EOS
  end

  service do
    run [opt_bin/"mako-agent", "run", "--no-update"]
    keep_alive true
    environment_variables PATH: std_service_path_env
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mako-agent --version")
  end
end
