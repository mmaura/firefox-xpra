#!/bin/bash
set -e

HTML_PORT="${XPRA_HTML_PORT:-10000}"
HTML_OPTION="${XPRA_HTML_OPTION:-off}"

XPRA_SSL_DIR="/etc/xpra"

mkdir -p "${XPRA_SSL_DIR}"

if [ ! -f "${XPRA_SSL_DIR}/key.pem" ] || [ ! -f "${XPRA_SSL_DIR}/cert.pem" ]; then
    echo "Generating Xpra SSL certificate"

    openssl req \
        -newkey rsa:4096 \
        -nodes \
        -x509 \
        -days 3650 \
        -subj "/CN=firefox-xpra" \
        -keyout "${XPRA_SSL_DIR}/key.pem" \
        -out "${XPRA_SSL_DIR}/ssl-cert.pem"
fi

pulseaudio --start --exit-idle-time=-1

exec xpra start :100 \
    --no-daemon \
    --html=${HTML_OPTION} \
    --bind-tcp=0.0.0.0:${HTML_PORT} \
    --ssl=yes \
    --pulseaudio=yes \
    --mdns=no \
    --speaker=on \
    --microphone=off \
    --webcam=no \
    --sharing=yes \
    --notifications=no \
    --clipboard=yes \
    --clipboard-direction=both \
    # --dbus-launch=yes \
    # --video-encoders=vaapi,webp,av1 \
    --start-child="firefox --no-remote" \
    --exit-with-children

paramiko
dbus


xauth


install 'python-avahi', 'python-zeroconf'
pyinotify
