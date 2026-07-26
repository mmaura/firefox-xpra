#!/bin/bash
set -e

mkdir -p /run/dbus

dbus-daemon --system

xpra start \
  :100 \
  --bind-tcp=0.0.0.0:10000 \
  --html=on \
  --start-child="firefox --no-remote" \
  --exit-with-children \
  --daemon=no
