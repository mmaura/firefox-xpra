FROM debian:trixie-slim

ENV DEBIAN_FRONTEND=noninteractive

# hadolint ignore=DL3008
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        gnupg \
    && mkdir -p /etc/apt/keyrings \
    && curl -fsSL https://xpra.org/xpra.asc \
       -o /usr/share/keyrings/xpra.asc \
    && curl -fsSL \
           https://raw.githubusercontent.com/Xpra-org/xpra/master/packaging/repos/trixie/xpra-lts.sources \
           -o /etc/apt/sources.list.d/xpra-lts.sources \
    && apt-get update \
    && apt-get install -y --no-install-recommends \
    firefox-esr \
    xpra \
    openbox \
    dbus-x11 \
    xterm \
    pulseaudio \
    mesa-utils \
    vainfo \
    && rm -rf /var/lib/apt/lists/* \
    && useradd -m -u 1000 firefox \
    && mkdir -p /run/user/1000 \
    && chown firefox:firefox /run/user/1000 \
    && chmod 700 /run/user/1000

COPY --chmod=755 entrypoint.sh /entrypoint.sh

USER firefox
ENV HOME=/home/firefox
ENV XDG_RUNTIME_DIR=/run/user/1000
ENV XPRA_HTML=on

EXPOSE 10000

ENTRYPOINT ["/entrypoint.sh"]
