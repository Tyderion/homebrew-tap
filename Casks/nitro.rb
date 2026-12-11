cask "nitro" do
  version "33.0.1"
  sha256 "4bd58a1619c2ac7f9758cb8995c8054b3474bc8b667f7dbab6467556d8f4da59"

  url "https://cdn.chillicream.com/app/Nitro-#{version}-mac-arm64.dmg"
  name "Nitro"
  desc "GraphQL IDE by ChilliCream"
  homepage "https://chillicream.com/products/nitro"

  auto_updates true
  depends_on arch: :arm64

  app "Nitro.app"
end
