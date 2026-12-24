#!/bin/sh

set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ISO=${ISO:-"$SCRIPT_DIR/openx.iso"}

if [ ! -f "$ISO" ]; then
    echo "qemu-start: ISO not found: $ISO" >&2
    exit 1
fi

if ! command -v qemu-system-x86_64 >/dev/null 2>&1; then
    echo "qemu-start: qemu-system-x86_64 is not installed" >&2
    exit 1
fi

exec qemu-system-x86_64 \
    ${ENABLE_KVM:-} \
    -cdrom "$ISO" \
    -boot d \
    -netdev user,id=net0,hostfwd=tcp::2222-:22 \
    -device virtio-net,netdev=net0 \
    -object rng-random,filename=/dev/urandom,id=rng0 \
    -device virtio-rng-pci,rng=rng0 \
    ${EXTRA_DRIVE:-} \
    -m 2048M \
    -vga std \
    -display gtk \
    -serial stdio \
    -usb \
    -device usb-tablet \
    -device usb-kbd
