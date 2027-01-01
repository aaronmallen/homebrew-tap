cask "mako" do
  arch arm: "aarch64", intel: "x64"

  version "26.12.4"
  sha256 arm:   "badbe55eb9f1a0fa7ec8685bdfef9aad1316df726dc3f54bf7a685692392f978",
         intel: "d09bbc2c74e1a56229d2744fecf29a98e8f0f183f9bcb8b7597d88dc19d76f6e"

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
