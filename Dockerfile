FROM debian:bookworm-slim

# Provide qemu for running ARM binaries under emulation.
RUN apt-get update \
    && apt-get install -y --no-install-recommends qemu-user-static ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/firmware

# Copy the extracted firmware root filesystem into the image.
COPY _US_AC18V1.0BR_V15.03.05.05_multi_TD01.bin.extracted/squashfs-root/ /opt/firmware

# Fix the symlinks that binwalk neutralized for safety during extraction.
RUN ln -sfn /var/etc /opt/firmware/etc \
    && ln -sfn /var/home /opt/firmware/home \
    && ln -sfn /var/root /opt/firmware/root

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
