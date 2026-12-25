#!/bin/sh
set -eu

JUST_VERSION=1.59.0

curl -fsSL \
    "https://github.com/casey/just/releases/download/${JUST_VERSION}/just-${JUST_VERSION}-x86_64-unknown-linux-musl.tar.gz" \
    -o /tmp/just.tar.gz

tar -xzf /tmp/just.tar.gz -C /usr/local/bin just
rm /tmp/just.tar.gz
