#!/bin/bash

echo "Extracting source files..."

mkdir -p "$SRCDIR" && cd "$SRCDIR" || exit 1

# extract <program> <version> <archive extension>
function extract
{
	local dir=$1-$2
	local archive=$ROOTDIR/gnu/$1/$dir.$3
	local patch=$ROOTDIR/patches/$dir.patch

	# .done is only written after a complete extraction, start again if the patch is newer
	[ -e "$dir/.done" ] && [ ! "$patch" -nt "$dir/.done" ] && return

	if [[ "$ENABLE_DOWNLOAD_CACHE" != "1" ]]; then
		archive=$DOWNLOADDIR/$dir.$3
	fi

	rm -rf "$dir"
	tar xvpf "$archive" || exit 1
	if [ -e "$patch" ]; then
		patch -d "$dir" -p1 -f < "$patch" || exit 1
	fi
	touch "$dir/.done" || exit 1
}

# Extract a library and put it in the GCC tree, replacing any previous version
function extract_into_gcc
{
	local gccdir=gcc-${GCCVER}${GCCREV}/$1
	extract "$@"
	# -a keeps the timestamps, otherwise make rebuilds the docs and needs makeinfo
	rm -rf "$gccdir" && cp -a "$1-$2" "$gccdir" || exit 1
}

extract binutils ${BINUTILSVER}${BINUTILSREV} tar.xz
extract gcc ${GCCVER}${GCCREV} tar.xz

extract_into_gcc mpc ${MPCVER}${MPCREV} tar.gz
extract_into_gcc mpfr ${MPFRVER}${MPFRREV} tar.xz
extract_into_gcc gmp ${GMPVER}${GMPREV} tar.xz

echo "Done"
