cask "studio-3t@2024.4.1" do
  version "2024.4.1"
  sha256 "66f3dafd2096b2dd85f64aa31803040c741acda520dae7ff7228abe1cdfed9ab"

  url "https://download.studio3t.com/studio-3t/mac-aarch64/#{version}/Studio-3T.dmg"
  name "Studio 3T"
  desc "MongoDB client and IDE, pinned to version 2024.4.1"
  homepage "https://studio3t.com/"

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "Studio 3T.app"
end
