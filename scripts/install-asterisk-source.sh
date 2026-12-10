#!/usr/bin/env bash
set -euo pipefail
source /etc/os-release
[[ "${ID:-}" == ubuntu && "${VERSION_ID:-}" == 24.04 ]] || { echo 'Ubuntu 24.04 LTS required' >&2; exit 2; }
AST_VERSION="${AST_VERSION:-22.12.0}"
URL="https://downloads.asterisk.org/pub/telephony/asterisk/asterisk-${AST_VERSION}.tar.gz"
SHA256="f8b2ba98aac6c4ff3376bc0a2868bea6ed577ca684efb7ec739ae6e8ce6e35e2"
sudo apt-get update
sudo apt-get install -y build-essential wget ca-certificates libncurses5-dev libssl-dev libxml2-dev libsqlite3-dev uuid-dev libjansson-dev libedit-dev pkg-config
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
curl -fL "$URL" -o "$tmp/asterisk.tar.gz"
echo "$SHA256  $tmp/asterisk.tar.gz" | sha256sum -c -
tar -xzf "$tmp/asterisk.tar.gz" -C "$tmp"
cd "$tmp/asterisk-${AST_VERSION}"
./configure --with-jansson-bundled=no
make menuselect.makeopts
menuselect/menuselect --enable codec_ulaw --enable codec_alaw --enable CORE-SOUNDS-EN-GSM --enable CORE-SOUNDS-FR-GSM menuselect.makeopts
make -j"$(nproc)"
sudo make install
sudo make samples
sudo make config
sudo systemctl daemon-reload
sudo systemctl enable asterisk
echo "Asterisk source installation completed: $AST_VERSION"

