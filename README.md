# Hamkor VPN (openfortivpn)

Scripts and aliases for connecting to the Hamkor Bank VPN using [openfortivpn](https://github.com/adrienverge/openfortivpn).

## Prerequisites

```bash
# macOS
brew install openfortivpn

# Ubuntu / Debian
sudo apt install openfortivpn

# Fedora / RHEL
sudo dnf install openfortivpn
```

## Setup (one time per machine)

```bash
git clone <this-repo> ~/projects/hamkor-vpn
cd ~/projects/hamkor-vpn
chmod +x setup.sh
./setup.sh
```

The script creates `~/.openfortivpn/hamkor.conf` (mode 600) with your credentials. That file is gitignored and must never be committed.

## Shell aliases

Add to your `~/.bashrc`, `~/.zshrc`, or both:

```bash
source ~/projects/hamkor-vpn/aliases.sh
```

Then reload your shell:

```bash
source ~/.bashrc   # or source ~/.zshrc
```

### Available commands

| Command | Description |
|---|---|
| `vpn-up` | Connect to VPN in the background |
| `vpn-down` | Disconnect |
| `vpn-status` | Print `UP` or `DOWN` |
| `vpn-log` | Stream the VPN log (`/tmp/vpn.log`) |

## Security notes

- `~/.openfortivpn/hamkor.conf` contains your plaintext password — keep it at mode 600 (the setup script does this automatically).
- `.gitignore` blocks `*.conf` so credentials are never accidentally committed.
- Each team member runs `setup.sh` with their own credentials; nothing personal is stored in this repo.
