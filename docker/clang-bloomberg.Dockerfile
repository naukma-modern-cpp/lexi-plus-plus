FROM debian:trixie-slim

COPY --from=ghcr.io/naukma-modern-cpp/lexi-plus-plus-dev:clang-bloomberg-binaries-02428a83 /usr/local/ /usr/local/

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        binutils \
        libc6-dev \
        libgcc-14-dev \
        cmake \
        make \
    && rm -rf /var/lib/apt/lists/* \
    && ls -d /usr/local/lib/*-linux-gnu > /etc/ld.so.conf.d/000-local-lib.conf \
    && ldconfig

ENV CC=clang
ENV CXX=clang++

WORKDIR /workspace
