# 🔒 NordVPN Meshnet - Home Assistant App

> Secure remote access to your Home Assistant over NordVPN's Meshnet

[![Home Assistant](https://img.shields.io/badge/Home%20Assistant-App-41BDF5?logo=home-assistant&logoColor=white)](https://www.home-assistant.io/)
[![Debian](https://img.shields.io/badge/Debian-13.8%20%28trixie%29-C70036?logo=debian&logoColor=white)](https://www.debian.org/)
![NordVPN](https://img.shields.io/badge/NordVPN-6.1.1-blue?logo=nordvpn)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

---

## What is Meshnet?

Instead of opening ports on your router or exposing anything to the internet, 
**Meshnet routes traffic through an encrypted WireGuard® tunnel directly between your own devices** - 
your phone and your Home Assistant box behave as if they were on the same private network, wherever they are.

No port forwarding, no dynamic DNS, no CGNAT problems. 
Only devices you explicitly allow can connect, and the connection is end-to-end encrypted (NordLynx).

> [!NOTE]
>
> This app runs a **Meshnet node**, which lets *your devices* reach Home Assistant remotely over an encrypted tunnel between your own machines. 
>
> It does **not** connect the Home Assistant host to NordVPN's VPN servers. Your traffic will still come from your IP.

---

### Why run it on Home Assistant?

- 🏠 **Always on** - runs alongside your existing HA setup, no extra hardware needed
- 🔓 **No router changes** - nothing exposed to the internet; works behind CGNAT
- 🔐 **Encrypted** - WireGuard-based tunnel between your devices only
- 📱 **Reach HA from anywhere** - Companion app, web UI, and API over Meshnet
- 🧩 **AdGuard Home compatible** - Meshnet DNS is forwarded to AdGuard on your LAN


---

## Installation

**Option 1 - One-click:**

[![Add repository to Home Assistant](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2FDCx91%2Fha-addons)

**Option 2 - Manual:**

Go to **Settings → Apps → App Store → ⋮ → Repositories** and add:

```
https://github.com/DCx91/ha-addons
```

Then find **NordVPN Meshnet** in the store and click **Install**.

---

## Configuration

| Option | Description | Default |
| --- | --- | --- |
| `token` | NordVPN access token (get one at [nordvpn.com](https://my.nordaccount.com/)) | - |
| `nickname` | Meshnet nickname for this device | *(device default)* |
| `meshnet_peers` | Peers (mesh IP or hostname) allowed to connect | `[]` |
| `allow_traffic_routing` | Also allow peers to route traffic via this node | `true` |
| `verbosity` | Daemon log level | `debug` |

Add your phone as a peer, and grant the permissions it needs:

```yaml
token: your-access-token
nickname: homeassistant-1
meshnet_peers:
  - 100.64.195.173
allow_traffic_routing: true
verbosity: debug
```

**Notes:**

- Each peer in `meshnet_peers` is granted **incoming access** (may reach this node's services, including Home Assistant) and **local network access** (may reach other devices on your LAN).
- `allow_traffic_routing` additionally permits peers to use this node as their internet exit. It is **also required for DNS forwarding** - the NordVPN daemon drops all forwarded peer traffic without the routing permission, including the DNS rules below. Turning it off means peers can reach the node itself, but nothing forwarded.
- Peer lists are declarative: **removing a peer from the list revokes its access** on the next restart.
- Restart after changing any option - permissions and firewall rules are reconciled at startup.

---

## Using with AdGuard Home

This app can forward DNS queries sent to the node's Meshnet address to **AdGuard Home on your LAN**, 
so your phone blocks ads and trackers even when you're away from home.

1. Check the app log for the line `Meshnet ready as <hostname>` - that hostname is this node's Meshnet address.
2. On Android: **NordVPN app → Profile → Settings → Custom DNS** → enter the hostname.
3. Done. Queries travel over Meshnet to this node, which forwards them to AdGuard Home.

Requirements: the phone must be listed in `meshnet_peers`, and `allow_traffic_routing` must be on.

---

## Credits

- [NordVPN Meshnet](https://nordvpn.com/meshnet/) - the mesh VPN this app exposes
- The NordVPN daemon is packaged from [drumandbytes/nordvpn](https://github.com/drumandbytes/nordvpn)
- Built for [Home Assistant](https://www.home-assistant.io/) with [bashio](https://github.com/hassio-addons/bashio)
