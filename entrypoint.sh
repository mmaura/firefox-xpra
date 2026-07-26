#!/bin/bash
set -e

HTML_OPTION="--html=off"

if [ "${XPRA_HTML}" = "on" ]; then
    HTML_OPTION="--html=on"
fi

xpra stop :100 || true

exec xpra start :100 \
    --no-daemon \
    --no-html \
    --bind-tcp=0.0.0.0:10000 \
    --pulseaudio=yes \
    --speaker=on \
    --microphone=off \
    --sharing=yes \
    --notifications=no \
    --clipboard=yes \
    --clipboard-direction=both \
    --dbus-launch=yes \
    --video-encoders=vaapi,webp,av1 \
    --start-child="firefox --no-remote"
