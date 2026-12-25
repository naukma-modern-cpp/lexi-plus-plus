FROM gcc:16.2.0

COPY docker/install_just.sh /tmp/install_just.sh

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        cmake \
        make \
        ca-certificates \
        curl \
    && sh /tmp/install_just.sh \
    && rm -rf /tmp/install_just.sh /var/lib/apt/lists/*

WORKDIR /workspace
