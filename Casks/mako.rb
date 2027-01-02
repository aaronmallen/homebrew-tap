cask "mako" do
  arch arm: "aarch64", intel: "x64"

  version "27.1.1"
  sha256 arm:   "8657a630215594e604ae5418c046e99011356c2d6c1552dd25e8683bc0b5a27b",
         intel: "4cf5343f5b2ed9f247032eb4c58bedd1f9d87f2f04b584412e24ad9ebaf3e6b7"

  url "https://aaronmallen.dev/aaron/mako/releases/download/#{version}/mako_#{version}_#{arch}.dmg"
  name "Mako"
  desc "Shows the stats of every host in a home lab"
  homepage "https://mako.aaronmallen.dev/"

  livecheck do
    url "https://aaronmallen.dev/aaron/mako.git"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on :macos

  app "Mako.app"

  caveats <<~EOS
    Mako has no Apple certificate, so macOS blocks it the first time.
    Open it once, then allow it in System Settings > Privacy & Security.
  EOS
end
