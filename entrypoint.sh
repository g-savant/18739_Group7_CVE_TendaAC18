#!/bin/sh
set -e

ROOT=/opt/firmware

# Best effort mounts; will be skipped if the container lacks privileges.
mount -t proc proc "$ROOT/proc" 2>/dev/null || true
mount -t sysfs sysfs "$ROOT/sys" 2>/dev/null || true
mount --bind /dev "$ROOT/dev" 2>/dev/null || true

# Default to an interactive shell inside the firmware rootfs.
if [ "$#" -eq 0 ]; then
    set -- /bin/sh
fi

exec chroot "$ROOT" "$@"
