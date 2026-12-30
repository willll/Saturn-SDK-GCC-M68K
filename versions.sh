#!/bin/bash

export BINUTILSVER=2.44
export BINUTILSREV=
export GCCVER=14.3.0
export GCCREV=
export MPCVER=1.3.1
export MPCREV=
export MPFRVER=4.2.2
export MPFRREV=
export GMPVER=6.3.0
export GMPREV=

export ENABLE_DOWNLOAD_CACHE=${ENABLE_DOWNLOAD_CACHE:=1}
# macOS cannot link static programs
[ "$(uname -s)" = Darwin ] && : ${ENABLE_STATIC_BUILD:=0}
export ENABLE_STATIC_BUILD=${ENABLE_STATIC_BUILD:=1}

exec "$@"
