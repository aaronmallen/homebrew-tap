# Homebrew tap

[Homebrew](https://brew.sh) packages for my projects.

| Name                                         | What it is                                  | Runs on                    |
| -------------------------------------------- | ------------------------------------------- | -------------------------- |
| [goldfish](https://goldfish.aaronmallen.dev) | Shared memory for agents                    | macOS, Linux               |
| [mako](https://mako.aaronmallen.dev)         | Shows the stats of every host in a home lab | macOS                      |
| [mako-agent](https://mako.aaronmallen.dev)   | Sends the stats of a host to Mako           | macOS, Linux               |
| [tntop](https://aaronmallen.dev/aaron/tntop) | Monitors a TrueNAS server from a terminal   | macOS ARM64, Linux x86-64  |

## Install

Install what you want:

```sh
brew install --cask aaronmallen/tap/goldfish
brew install --cask aaronmallen/tap/mako
brew install aaronmallen/tap/mako-agent
brew install aaronmallen/tap/tntop
```

This takes the packages from the copy of this tap on GitHub. To take them from its home, add the tap first:

```sh
brew tap aaronmallen/tap https://aaronmallen.dev/aaron/homebrew-tap.git
```

### Mako

Mako has no Apple certificate, so macOS blocks it the first time. Open it once, then allow it in System Settings under
Privacy & Security.

### The agent

Start it, and have it start when you log in:

```sh
brew services start mako-agent
```

Anyone who can reach port 7332 can read the basics of the host, such as CPU, memory and disks. Keep that port on a
network you trust.

Processes, containers, software, open ports and the change log show only in a Mako that you approve. In Mako, open
Servers, press "Not approved" of the host, then "Ask for approval". Then run this on the host:

```sh
mako-agent approve
```

Homebrew updates this agent, so the "Update" button in Mako does not. Run this in its place:

```sh
brew upgrade mako-agent
brew services restart mako-agent
```

The [install script](https://mako.aaronmallen.dev) also sets up the agent. Use one of the two, not both. Use the script
to change the address it listens on, or to keep the software and ports of the host from approved Makos too.
