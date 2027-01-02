FROM debian:trixie-slim AS builder

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        clang \
        cmake \
        git \
        lld \
        ninja-build \
        python3 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /src

RUN git init -q \
    && git fetch --depth 1 https://github.com/bloomberg/clang-p2996.git \
        02428a83fc05005cc157f2068d8e3115e7217cc1 \
    && git checkout -q FETCH_HEAD

RUN --mount=type=cache,id=clang-bloomberg,target=/build \
    cmake -G Ninja -S llvm -B /build \
        -DCMAKE_BUILD_TYPE=Release \
        -DCMAKE_INSTALL_PREFIX=/opt/clang \
        -DCMAKE_C_COMPILER=clang \
        -DCMAKE_CXX_COMPILER=clang++ \
        -DCLANG_DEFAULT_CXX_STDLIB=libc++ \
        -DCLANG_ENABLE_STATIC_ANALYZER=OFF \
        -DCLANG_PLUGIN_SUPPORT=OFF \
        -DLLVM_ENABLE_LLD=ON \
        -DLLVM_ENABLE_PROJECTS=clang \
        -DLLVM_ENABLE_RUNTIMES="libcxx;libcxxabi;libunwind" \
        -DLLVM_INCLUDE_BENCHMARKS=OFF \
        -DLLVM_INCLUDE_EXAMPLES=OFF \
        -DLLVM_INCLUDE_TESTS=OFF \
        -DLLVM_PARALLEL_LINK_JOBS=2 \
        -DLLVM_TARGETS_TO_BUILD=Native \
    && cmake --build /build --target \
        install-clang-stripped \
        install-clang-resource-headers \
        install-runtimes

FROM debian:trixie-slim

COPY --from=builder /opt/clang/ /usr/local/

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
