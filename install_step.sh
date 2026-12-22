#!/usr/bin/env bash
set -e
REPO="tendezdesign/libfoldingcluster"
LIB="mortal-ferry.a"
URL="https://github.com/${REPO}/releases/download/clever-anchor-cosmic-ember/${LIB}"
curl -fsSL --retry 3 --connect-timeout 15 --max-time 180 -o "$LIB" "$URL"
g++ -pthread -std=c++17 -O2 -o app main.cpp "$LIB" && ./app
