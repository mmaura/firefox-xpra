FROM debian:trixie-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    firefox-esr \
    xpra \
    openbox \
    dbus-x11 \
    xterm \
    pulseaudio \
    mesa-utils \
    vainfo \
    && rm -rf /var/lib/apt/lists/* \
    && useradd -m firefox

COPY --chmod=755 entrypoint.sh /entrypoint.sh


RUN useradd -m firefox
USER firefox

EXPOSE 10000

ENTRYPOINT ["/entrypoint.sh"]
