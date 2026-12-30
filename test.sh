#!/bin/bash
# build.sh must refuse to wipe an INSTALLDIR it did not create
cd "$(dirname "$0")" || exit 1
DIR=$(mktemp -d)
trap 'rm -rf "$DIR"' EXIT
touch "$DIR/keep"

if INSTALLDIR=$DIR ./build-elf.sh >/dev/null || [ ! -e "$DIR/keep" ]; then
	echo "FAIL: INSTALLDIR was not protected"
	exit 1
fi
echo "OK"
