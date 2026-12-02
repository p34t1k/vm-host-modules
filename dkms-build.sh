#!/bin/sh
# Build vmmon/vmnet with the same compiler the target kernel was built with.
set -e
KV="$1"; KSRC="$2"
KCC=$(sed -n 's/^CONFIG_CC_VERSION_TEXT="\([^ ]*\) .*/\1/p' "$KSRC/.config")
command -v "$KCC" >/dev/null 2>&1 || KCC=gcc
echo "dkms-build: kernel $KV, CC=$KCC"
make -C vmmon-only VM_UNAME="$KV" CC="$KCC"
make -C vmnet-only VM_UNAME="$KV" CC="$KCC"
