# Homebrew cask for the Developer ID build. Lives in your own tap, a GitHub
# repository named homebrew-tap: Casks/passage.rb. Scripts/release-homebrew.sh
# fills in version and sha256.
cask "passage" do
  version "0.1.0"
  sha256 "ea7eda36cccff446858407617934c31f6f591d55e4e94b84e29dc9ed93693964"

  url "https://github.com/vchaindz/homebrew-tap/releases/download/v#{version}/Passage-#{version}.zip"
  name "Passage"
  desc "WireGuard client that shows whether the tunnel really works"
  homepage "https://github.com/vchaindz/homebrew-tap"

  depends_on macos: ">= :sonoma"

  app "Passage.app"

  uninstall quit: "ch.dzlabs.passage.direct"

  zap trash: [
    "~/Library/Containers/ch.dzlabs.passage.direct",
    "~/Library/Group Containers/J5E8C2WCET.ch.dzlabs.passage.direct",
  ]

  caveats <<~EOS
    On first launch, allow Passage's network extension in
    System Settings > General > Login Items & Extensions.
  EOS
end
