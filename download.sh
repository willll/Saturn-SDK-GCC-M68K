#!/bin/bash
mkdir -p "$DOWNLOADDIR" && cd "$DOWNLOADDIR" || exit 1

if command -v curl >/dev/null; then
	FETCH="curl --retry 5 --retry-delay 5 --connect-timeout 30 -f -L -O"
elif command -v wget >/dev/null; then
	FETCH="wget --tries=5 -c"
else
	echo "Could not find either curl or wget, please install either one to continue"
	exit 1
fi

function fetch
{
	$FETCH "$1" || { echo "$1 not downloaded."; exit 1; }
}

# Download an archive and its signature, and check it against the bundled keyring
function fetch_signed
{
	local archive=${1##*/}
	fetch "https://ftp.gnu.org/gnu/$1.sig"
	fetch "https://ftp.gnu.org/gnu/$1"
	gpg --no-default-keyring --keyring "$ROOTDIR/gnu/gnu-keyring.gpg" --verify "$archive.sig" "$archive" ||
		{ echo "Failed to verify GPG signature for $archive"; exit 1; }
}

fetch_signed binutils/binutils-${BINUTILSVER}${BINUTILSREV}.tar.xz
fetch_signed gcc/gcc-${GCCVER}${GCCREV}/gcc-${GCCVER}${GCCREV}.tar.xz
fetch_signed mpc/mpc-${MPCVER}${MPCREV}.tar.gz
fetch_signed mpfr/mpfr-${MPFRVER}${MPFRREV}.tar.xz
fetch_signed gmp/gmp-${GMPVER}${GMPREV}.tar.xz
