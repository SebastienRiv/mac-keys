#!/bin/sh
# mac-keys installer: downloads the latest release and installs it with apt.
#   curl -fsSL https://raw.githubusercontent.com/SebastienRiv/mac-keys/main/install.sh | sh
set -eu

REPO="SebastienRiv/mac-keys"
URL="https://github.com/$REPO/releases/latest/download/mac-keys_all.deb"

if ! command -v apt >/dev/null 2>&1; then
    echo "mac-keys: this installer needs apt (Ubuntu, Debian, Mint, Pop!_OS...)." >&2
    exit 1
fi

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
# apt downloads as the unprivileged _apt user: make the file readable to it.
chmod 755 "$TMP"

echo "→ Downloading $URL"
curl -fsSL -o "$TMP/mac-keys_all.deb" "$URL"
chmod 644 "$TMP/mac-keys_all.deb"

echo "→ Installing (sudo will ask for your password)"
# </dev/tty: let apt / debconf ask questions even when piped from curl.
sudo apt install -y "$TMP/mac-keys_all.deb" </dev/tty

echo
echo "Done. Log out and back in, then try Cmd+C / Cmd+V."
echo "Change the keyboard language later with: sudo dpkg-reconfigure mac-keys"
