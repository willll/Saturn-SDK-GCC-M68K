# | SEGA SATURN HITACHI Motorola 68000 GCC C COMPILER |

## |OVERVIEW|

This is an -optimised- version of the GCC C compiler for SCSP (Motorola 68EC000)
microprocessors.

## |BUILDING|

Currently, only GNU/Linux and Windows (through MSYS2, see below) are actively
supported. Other operating systems may work with modification to the build
files. If you have made changes to build on a non-supported operating system,
please use GitHub to make a pull request. All new build platforms are very much
appreciated.

From the root of this repository, run:

> ./build-elf.sh

The compiler is installed in `toolchain/toolchain`. The machine types are
detected by `var-elf.sh`, and the program versions are set in `versions.sh`.
Fixes in `patches/<program>-<version>.patch` are applied to the sources (needs
`patch`).

These environment variables can be set before the build:

- **INSTALLDIR** : where to install the compiler. It is wiped before each build,
  so the build stops if it contains files that a previous build did not create.
- **PROGRAM_PREFIX** : the prefix used before the tool's name (default `m68k-`,
  as in `m68k-gcc`).
- **TARGETMACH** : the architecture the compiler generates code for (default
  `m68k-elf`).
- **ENABLE_DOWNLOAD_CACHE** : 1 (default) uses the archives in `gnu/`, 0 downloads
  and verifies them (needs gpg, and curl or wget).
- **ENABLE_STATIC_BUILD** : 1 (default, except on macOS) links the tools
  statically, 0 links them dynamically.
- **MAKEFLAGS** : options for make (default: one job per core).

`./test.sh` checks that the build does not wipe a directory it did not create.

### |MSYS2|

It is possible to buid using https://www.msys2.org/, 
once the installation is finished, start Minty and :
* Upgrade the system  > pacman -Syu
* Install gcc > pacman -S mingw-w64-ucrt-x86_64-gcc
* Add /ucrt64/bin to $PATH > echo "export PATH=$PATH:/ucrt64/bin" >> ~/.bashrc
* reload .bashrc > source ~/.bashrc
* Install git > pacman -S git
* Install wget > pacman -S wget
* Install make and co > pacman -S make patch automake texinfo bison autoconf mingw-w64-ucrt-x86_64-libiconv
* clone this repository
* > ./build-elf.sh
