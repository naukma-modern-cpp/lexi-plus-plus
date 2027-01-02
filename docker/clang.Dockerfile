FROM debian:trixie-slim

COPY scripts/install_clang.sh /tmp/install_clang.sh

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        cmake \
        make \
    && bash /tmp/install_clang.sh 23 \
    && apt-get purge -y --auto-remove curl \
    && rm -rf /tmp/install_clang.sh /var/lib/apt/lists/*

ENV CC=clang
ENV CXX=clang++

WORKDIR /workspace
