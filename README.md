# vchaindz/tap

Homebrew tap for Passage, a WireGuard client for macOS that shows whether
the tunnel really works: live handshake checks, latency, packet loss and
traffic.

```sh
brew tap vchaindz/tap
brew trust --cask vchaindz/tap/passage
brew install --cask passage
```

Homebrew asks you to trust casks from taps outside its own catalog;
`brew trust` does that for this one cask only.

On first launch, allow Passage's network extension in System Settings →
General → Login Items & Extensions.

Requires macOS 14 (Sonoma) or later. The app is signed with Developer ID and
notarized by Apple.

WireGuard is a registered trademark of Jason A. Donenfeld. Passage is not
affiliated with or endorsed by the WireGuard project.
