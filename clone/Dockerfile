FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates rclone \
    && rm -rf /var/lib/apt/lists/*

COPY entrypoint.sh /usr/local/bin/clone-entrypoint
ENTRYPOINT ["/bin/sh", "/usr/local/bin/clone-entrypoint"]