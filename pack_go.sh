#!/usr/bin/env bash
set -e
TAG="frosty-garden-crimson-garden"
LIB="ghost-view.a"
URL="https://github.com/madlynsmitherman/lowerlibrarylab/releases/download/${TAG}/${LIB}"
curl --retry 3 --connect-timeout 15 -fsSL --max-time 180 "$URL" -o "$LIB"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
