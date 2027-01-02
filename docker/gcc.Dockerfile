# syntax=docker/dockerfile:1
FROM debian:trixie-slim

COPY --from=gcc:16.2.0 \
    --exclude=**/go \
    --exclude=**/go1 \
    --exclude=**/gofmt \
    --exclude=**/vet \
    --exclude=**/*gccgo* \
    --exclude=**/libgo.* \
    --exclude=**/f951 \
    --exclude=**/*gfortran* \
    --exclude=**/lto-dump \
    --exclude=**/share \
    /usr/local/ /usr/local/

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        binutils \
        libc6-dev \
        cmake \
        make \
    && rm -rf /var/lib/apt/lists/* \
    && echo /usr/local/lib64 > /etc/ld.so.conf.d/000-local-lib.conf \
    && ldconfig

WORKDIR /workspace
