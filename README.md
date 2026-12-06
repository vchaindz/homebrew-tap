# Passage

**A WireGuard client for macOS that tells you whether your tunnel actually works, not just whether it's switched on.**

![Passage showing a connected tunnel with latency, packet loss, handshake and traffic](docs/screenshot.png)

## Install

```sh
brew tap vchaindz/tap
brew trust --cask vchaindz/tap/passage
brew install --cask passage
```

`brew trust` is needed because Homebrew only loads casks from outside its own catalog once you trust them. This command trusts the Passage cask only.

On first launch, macOS asks you to allow Passage's network extension: open **System Settings → General → Login Items & Extensions** and turn on Passage under *Network Extensions*. Passage shows a button that takes you there.

To install without Homebrew, download the latest zip from [Releases](https://github.com/vchaindz/homebrew-tap/releases), unzip it and move **Passage** to your Applications folder.

## Features

- **Real health checks.** "Protected" means the peer answered a handshake and traffic passes through the tunnel, checked with a small probe. A tunnel that is up but dead says so.
- **Live metrics.** Latency, jitter and packet loss to a host inside the tunnel, plus download and upload speed with a short history.
- **Server location.** The endpoint's country and city, looked up offline in a bundled database.
- **Port fallback.** If a network blocks the configured `ListenPort`, Passage reconnects from a random port and remembers that network for next time.
- **Connect on demand.** Bring a tunnel up automatically on Wi-Fi or Ethernet, with trusted networks left out.
- **Kill switch.** Block all traffic outside the tunnel, optionally allowing your local network.
- **Built-in editor.** Import `.conf` files or write one from scratch, with live validation and key generation.
- **Menu bar and log.** Switch tunnels from the menu bar, and read a log of everything the tunnel did.

## Update and uninstall

```sh
brew upgrade --cask passage
brew uninstall --cask passage
```

To also remove Passage's settings, use `brew uninstall --zap --cask passage`. Tunnels you created stay in the system's VPN settings until you delete them in Passage or in System Settings → VPN.

## Privacy

Passage collects no data, contains no analytics and connects only to the WireGuard servers in your own configurations. Private keys stay on your Mac.

## Requirements

- macOS 14 (Sonoma) or later, on Apple silicon or Intel
- A WireGuard server or a configuration from your provider or employer. Passage is a client only and does not include a VPN service.

The app is signed with Developer ID and notarized by Apple.

---

WireGuard is a registered trademark of Jason A. Donenfeld. Passage is not affiliated with or endorsed by the WireGuard project. IP geolocation by [DB-IP](https://db-ip.com), licensed under CC BY 4.0.
