cask "goldfish" do
  arch arm: "aarch64", intel: "x86_64"

  version "27.1.1"
  sha256 arm:          "0a8e62d6722eeafbef3c6cef5965c383047b6096f5719ebb741e7b7246f13f97",
         intel:        "cdad13c500ba2e2ff980e1921cad85f1a08e8b5dde703da53970ebd620490a54",
         arm64_linux:  "f25d6d081b301728f3c0d315a9b7ed49f5e4aed758282f4f500c0689a104eec5",
         x86_64_linux: "1c21f7bae73f6b2ab5b66342c9d8ecb1206205611bf8778c0327b5b161cb6c8a"

  on_macos do
    url "https://aaronmallen.dev/aaron/goldfish/releases/download/#{version}/goldfish-#{version}-#{arch}.dmg"

    app "Goldfish.app"
    binary "#{appdir}/Goldfish.app/Contents/MacOS/goldfish"
  end
  on_linux do
    url "https://aaronmallen.dev/aaron/goldfish/releases/download/#{version}/goldfish-#{version}-#{arch}-unknown-linux-gnu.tar.gz"

    binary "goldfish-#{version}-#{arch}-unknown-linux-gnu/goldfish"
    binary "goldfish-#{version}-#{arch}-unknown-linux-gnu/goldfish-desktop"
  end

  name "Goldfish"
  desc "Shared memory for agents"
  homepage "https://goldfish.aaronmallen.dev/"

  livecheck do
    url "https://aaronmallen.dev/aaron/goldfish.git"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
