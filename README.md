# Umbrel community app store

A small app store for a home Umbrel. To add it, open the App Store on your Umbrel, choose **Community App Stores**, and paste this repository's URL.

## Transmission VPN

Transmission that can only reach the internet through Proton VPN, using [Gluetun](https://github.com/qdm12/gluetun). It stands in for the official Transmission app, so Radarr, Sonarr and Prowlarr can use it.

- Transmission shares Gluetun's network and has none of its own. If the VPN is down, it is offline.
- It cannot start connections to the Umbrel, its other apps or the home network. It only answers them.
- Other apps can use the VPN through a web proxy. For Prowlarr, open **Settings > General > Proxy** and enter host `fear-transmission-vpn_vpn_1` and port `8888`.
- Proton's forwarded port is passed to Transmission automatically.
- The WireGuard private key is read from `data/gluetun/wireguard_private_key` in the app's data folder on the Umbrel. **Never commit a key to this repository.**

Needs a paid Proton plan and a WireGuard configuration made with NAT-PMP (port forwarding) turned on.

## Home Addresses

Opens apps at names such as `watch.example.com` on the home network, using [Traefik](https://github.com/traefik/traefik) and a free Let's Encrypt certificate. It takes its own address on the home network, because Umbrel already uses ports 80 and 443. Nothing is opened to the internet.

Save two files in `data/proxy` in the app's data folder on the Umbrel. **Never commit either one.**

- `cloudflare_token`: a Cloudflare token made from the "Edit zone DNS" template, limited to your domain.
- `proxy.conf`: your domain, a free address outside your router's automatic range, and one line per app:

```
domain example.com
address 192.168.1.5/24
service watch http://jellyfin_server_1:8096
service request http://jellyseerr_server_1:5055
```

Optional: a separate Jellyfin address for shared TVs. Add the line `tv tv watch` to `proxy.conf` (the TV's name, then Jellyfin's service name) and save a Jellyfin API key (**Dashboard > API Keys**) as `jellyfin_key` in the same folder. **Never commit it.** Quick Connect must be on in Jellyfin, which is the default. Then:

- `tv.example.com` shows a tile for each person you choose and signs them in with one tap, even if they have a password. Choose people in Jellyfin: **Dashboard > Users >** the person **> Hide this user from login screens**. Administrators still need their password.
- `watch.example.com` lists nobody, so people sign in to their own account on their own devices.

Anyone on your home network can open the TV address, so only show people who are fine with that.

In Cloudflare, add an `A` record named `*` that points to that address, with the proxy turned off (grey cloud). Restart the app after changing `proxy.conf`.

## Drive Temps

Shows hard drive and processor temperatures in a home screen widget. It only reads `Home/heat-guard/now.txt`, which a separate `heat-guard` service on the Umbrel must keep up to date; without it, the widget says "No reading". The warning levels in `docker-compose.yml` should match that service.
