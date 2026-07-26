#!/bin/bash

xpra attach tcp://127.0.0.1:10000 \
    --encoding=webp \
    --quality=95 \
    --min-quality=70 \
    --speaker=on \
    --microphone=off \
    --clipboard=yes \
    --clipboard-direction=both \
    --start firefox
XPRA_PID=$!

echo "Xpra est lancé (PID: $XPRA_PID), en attente de fermeture..."
wait $XPRA_PID
