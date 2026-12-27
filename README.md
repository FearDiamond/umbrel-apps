# Umbrel community app store

A small app store for a home Umbrel. To add it, open the App Store on your Umbrel, choose **Community App Stores**, and paste this repository's URL.

## Transmission VPN

Transmission that can only reach the internet through Proton VPN, using [Gluetun](https://github.com/qdm12/gluetun). It stands in for the official Transmission app, so Radarr, Sonarr and Prowlarr can use it.

- Transmission shares Gluetun's network and has none of its own. If the VPN is down, it is offline.
- Proton's forwarded port is passed to Transmission automatically.
- The WireGuard private key is read from `data/gluetun/wireguard_private_key` in the app's data folder on the Umbrel. **Never commit a key to this repository.**

Needs a paid Proton plan and a WireGuard configuration made with NAT-PMP (port forwarding) turned on.
