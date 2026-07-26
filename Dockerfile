FROM debian:trixie-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt install -y \
    firefox-esr \
    xpra \
    openbox \
    dbus-x11 \
    xterm \
    pulseaudio \
    mesa-utils \
    vainfo \
    && rm -rf /var/lib/apt/lists/*

COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

RUN useradd -m firefox
USER firefox

EXPOSE 10000

ENTRYPOINT ["/entrypoint.sh"]
