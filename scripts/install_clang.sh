#!/bin/bash
set -euo pipefail

CLANG_VERSION="${1:-}"
KEYRING=/etc/apt/keyrings/llvm.asc

case "${CLANG_VERSION}" in
    20|21|22|23) ;;
    *)
        echo "error: clang version must be 20, 21, 22 or 23, got: '${CLANG_VERSION}'" >&2
        echo "usage: $0 <clang-version>" >&2
        exit 1
        ;;
esac

missing=""
command -v curl > /dev/null || missing="${missing} curl"
[ -f /etc/ssl/certs/ca-certificates.crt ] || missing="${missing} ca-certificates"

if [ -n "${missing}" ]; then
    echo "error: install these packages first:${missing}" >&2
    exit 1
fi

curl -fsSL https://apt.llvm.org/llvm-snapshot.gpg.key -o "${KEYRING}"
chmod 644 "${KEYRING}"
echo "deb [signed-by=${KEYRING}] https://apt.llvm.org/trixie/ llvm-toolchain-trixie-${CLANG_VERSION} main" \
    > /etc/apt/sources.list.d/llvm.list

apt-get update
apt-get install -y --no-install-recommends "clang-${CLANG_VERSION}"

ln -s "/usr/bin/clang-${CLANG_VERSION}" /usr/local/bin/clang
ln -s "/usr/bin/clang++-${CLANG_VERSION}" /usr/local/bin/clang++
