# shh_linux_Kali

A Bash utility for Termux/Linux that discovers a Kali machine on the local IPv4 network and opens an interactive SSH session.

## Install or update

Run in Termux:

\`\`\`bash
curl -fsSL --proto '=https' --tlsv1.2 https://raw.githubusercontent.com/saga-180/shh_linux_Kali/main/install.sh | bash
\`\`\`

The installer downloads the current client, validates its Bash syntax, backs up an existing installation, and replaces it atomically.

## Usage

\`\`\`bash
linux
linux --diagnose
linux --help
\`\`\`

## Terminal compatibility

Version 2.1.0 does not edit remote .zshrc, .bashrc, .inputrc, or other shell configuration files. It does not force a terminal type. OpenSSH receives the actual local TERM and forwards it when allocating the interactive PTY.

Paste and arrow-key behavior depends on the terminal emulator, its key mappings, the local SSH client, the remote PTY, and the remote shell line editor. The connector must not make unrelated changes to the remote user's shell.

If paste or arrow keys remain malformed, run linux --diagnose in Termux and report the output. Also check the Termux app keyboard/extra-keys settings and ensure its terminal type is appropriate.

## Discovery

1. Tries saved, previously verified IPv4 addresses first.
2. Uses ip -o -4 addr when available.
3. Falls back to parsing ifconfig -a when needed.
4. Scans detected local IPv4 networks with Nmap.
5. Verifies a candidate by connecting over SSH and checking the remote hostname.
6. Saves a newly verified address at the front of the local cache.

Saved addresses: ~/.cache/shh_linux_Kali/known-kali-ips (or $XDG_CACHE_HOME).

## SSH security

- Uses the existing SSH identity.
- Enforces strict host-key checking.
- Uses HostKeyAlias=kali-lan by default.
- Never auto-accepts unknown host keys.
- Never copies private keys or modifies authorized_keys.
- Never executes arbitrary remote shell commands.
- Never modifies remote shell startup files.

The Kali host key must already be trusted in the local known_hosts file under the configured alias.

## Requirements

- OpenSSH client for connecting.
- Nmap and Python 3 for network discovery.
- iproute2 or net-tools for local interface discovery. The saved-address path does not require Nmap or Python.

On Termux, install missing discovery tools with:

\`\`\`bash
pkg install openssh nmap python net-tools
\`\`\`

## Configuration

- KALI_SSH_USER (default: besho)
- KALI_SSH_PORT (default: 22)
- KALI_EXPECTED_HOST (default: kali)
- KALI_HOST_ALIAS (default: kali-lan)
- KALI_CONNECT_TIMEOUT (default: 5 seconds)

## Scope

This is a client-side discovery and SSH connection utility. It is not a remote command bridge and does not run arbitrary commands on Kali.
