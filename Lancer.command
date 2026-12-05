#!/bin/sh
set -eu
SOURCE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
if ! command -v python3 >/dev/null 2>&1; then
    printf "Python 3.9 ou plus est requis : https://www.python.org/downloads/macos/\n"
    exit 1
fi
exec python3 "$SOURCE/tokenflex" "$@"
