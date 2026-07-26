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
    xpra-x11 \
    xpra-codecs \
    xauth \
    openbox \
    dbus-x11 \
    xterm \
    mesa-utils \
    vainfo \
    pulseaudio \
    pulseaudio-utils \
    python3-dbus \
    python3-pyinotify \
    python3-xdg \
    openssl \
    && rm -rf /var/lib/apt/lists/* \
    && rm -rf /etc/xpra/key.pem \
    && rm -rf /etc/xpra/ssl-cert.pem \
    && useradd -m -u 1000 firefox \
    && mkdir -p /run/user/1000 \
    && chown firefox:firefox /run/user/1000 \
    && chmod 700 /run/user/1000 \
    && mkdir -p /home/firefox/.config/xpra \
    && chown -R firefox:firefox /home/firefox/.config \
    && mkdir -p /etc/xpra \
    && chown -R firefox:firefox /etc/xpra \
    && mkdir -p /tmp/.X11-unix \
    && chmod 1777 /tmp/.X11-unix

COPY --chmod=755 entrypoint.sh /entrypoint.sh

USER firefox
ENV HOME=/home/firefox
ENV XDG_CONFIG_HOME=/home/firefox/.config
ENV XDG_RUNTIME_DIR=/run/user/1000
ENV XPRA_HTML=on

EXPOSE 10000

ENTRYPOINT ["/entrypoint.sh"]
