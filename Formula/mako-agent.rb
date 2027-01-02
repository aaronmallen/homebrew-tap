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
      url "https://aaronmallen.dev/aaron/mako/releases/download/27.1.1/mako-agent-27.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "a15c8d8bf7982a2c2f4a24fd40fee53856d29ce10d7e71d3900a2a0f4c0d3124"
    end

    on_intel do
      url "https://aaronmallen.dev/aaron/mako/releases/download/27.1.1/mako-agent-27.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "794a9e1bbe0e5c8c7af1a846affd2d8bd23aa9edf2af2be8771c9e11f6ea54bd"
    end
  end

  on_linux do
    on_arm do
      url "https://aaronmallen.dev/aaron/mako/releases/download/27.1.1/mako-agent-27.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b7cbaaa67c96fda63ff38ea0f1b7fa462bfaad49289520ac2ef0bf9a3a3788b"
    end

    on_intel do
      url "https://aaronmallen.dev/aaron/mako/releases/download/27.1.1/mako-agent-27.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f8e597471a093dcec2d18dd1607a5a9c1eab83575a72a554d7a68a6848cac81"
    end
  end

  def install
    bin.install "mako-agent"
  end

  def caveats
    <<~EOS
      Anyone who can reach port 7332 can read the basics of this host, such as CPU, memory and disks.
      Keep that port on a network you trust.

      Processes, containers, software, open ports and the change log show only in a Mako that you approve.
      In Mako, open Servers, press "Not approved" of this host, then "Ask for approval". Then run here:
        mako-agent approve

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
