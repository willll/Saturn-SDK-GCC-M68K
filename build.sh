#!/bin/bash

HINT="is not set, run build-elf.sh instead"
: "${ROOTDIR:?$HINT}"
: "${DOWNLOADDIR:?$HINT}"
: "${SRCDIR:?$HINT}"
: "${BUILDDIR:?$HINT}"
: "${INSTALLDIR:?$HINT}"
: "${TARGETMACH:?$HINT}"
: "${BUILDMACH:?$HINT}"
: "${HOSTMACH:?$HINT}"
: "${PROGRAM_PREFIX:?$HINT}"

# Use every core unless the caller chose otherwise
export MAKEFLAGS=${MAKEFLAGS:--j$(nproc 2>/dev/null || sysctl -n hw.ncpu)}

# INSTALLDIR is wiped before each build: only do so if a previous build created it
MARKER="$INSTALLDIR/.saturn-m68k-toolchain"
if [ -n "$(ls -A "$INSTALLDIR" 2>/dev/null)" ] && [ ! -e "$MARKER" ]; then
	echo "$INSTALLDIR is not empty and was not created by this script."
	echo "Empty it yourself or choose another INSTALLDIR."
	exit 1
fi
rm -rf "$INSTALLDIR"
mkdir -p "$INSTALLDIR" && touch "$MARKER" || exit 1

if [[ "$ENABLE_DOWNLOAD_CACHE" != "1" ]]; then
	./download.sh || { echo "Failed to retrieve the files necessary for building GCC"; exit 1; }
fi

./extract-source.sh || { echo "Failed to extract the source files necessary for building GCC"; exit 1; }
./build-binutils.sh || { echo "Failed building binutils"; exit 1; }
./build-gcc-bootstrap.sh || { echo "Failed building the bootstrap phase of GCC"; exit 1; }

./build-gcc-final.sh || { echo "Failed building the final phase of GCC"; exit 1; }
