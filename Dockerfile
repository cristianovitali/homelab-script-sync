FROM debian:bookworm-slim

LABEL org.opencontainers.image.title="HomeLab Script Sync"
LABEL org.opencontainers.image.version="1.0.2"
LABEL org.opencontainers.image.description="Centralized script distribution with local execution"

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        bash \
        coreutils \
        diffutils \
        util-linux \
        grep \
        python3-minimal && \
    rm -rf /var/lib/apt/lists/*

COPY homelab-script-sync /usr/local/sbin/homelab-script-sync
COPY entrypoint.sh /entrypoint.sh

RUN chmod 0755 \
    /usr/local/sbin/homelab-script-sync \
    /entrypoint.sh

ENV SYNC_INTERVAL=300
ENV REPO=/mnt/homelab-scripts
ENV CONFIG=/config/script-sync.conf
ENV LOCK_FILE=/state/script-sync.lock

USER 0:0

ENTRYPOINT ["/entrypoint.sh"]
