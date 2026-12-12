# shh_linux_Kali

A Bash utility for Termux and desktop Linux that discovers a Kali machine on local IPv4 networks and opens an SSH session.

## One-command install

After this repository is made public, install on Termux with:

```bash
curl -fsSL https://raw.githubusercontent.com/saga-180/shh_linux_Kali/main/install.sh | bash
```

The installer downloads the latest `linux` command, checks its Bash syntax, and installs it into Termux's executable directory. On desktop Linux it installs to `~/.local/bin`; add that directory to PATH if needed.

Run the installer command only from this repository's official GitHub URL.

## Requirements

SSH client, Nmap, ifconfig (net-tools), and Python 3. The `linux` command attempts to install missing dependencies using Termux pkg or Debian-family apt-get.

## Discovery

1. Tries all previously verified IP addresses, newest first.
2. If none responds, reads IPv4 addresses and netmasks from `ifconfig -a`. This avoids relying on Netlink, which may be restricted in Termux.
3. Scans each detected local IPv4 network for the configured SSH port with Nmap.
4. Verifies each candidate by running `hostname` over SSH; default expected hostname is `kali`.
5. On success, moves that address to the front while preserving the other saved addresses.
6. On failure, preserves the saved list.

Address list: `~/.cache/shh_linux_Kali/known-kali-ips` (or `XDG_CACHE_HOME`).

## SSH security

Uses the device's existing SSH identity and strict host-key checking. `HostKeyAlias=kali-lan` means the Kali host key must already be trusted in that device's `known_hosts` under that alias. It never copies private keys, auto-accepts unknown host keys, or changes Kali's `authorized_keys`.

## Configuration

- `KALI_SSH_USER` (default: `besho`)
- `KALI_SSH_PORT` (default: `22`)
- `KALI_EXPECTED_HOST` (default: `kali`)
- `KALI_HOST_ALIAS` (default: `kali-lan`)
- `KALI_CONNECT_TIMEOUT` (default: `4` seconds)

## Scope

This first version is a client-side discovery and connection utility. Automatic new-device enrollment and device blocking are deferred until the server-side setup can be configured on Kali.
