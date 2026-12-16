SUMMARY = "Precompiled Node.js native binary"
DESCRIPTION = "Installs precompiled Node.js for the OpenBMC build host"
HOMEPAGE = "https://nodejs.org/"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://LICENSE;md5=edc0683b77d2c503217642fa000b5b31"

PV = "24.20.0"

SRC_URI = "https://nodejs.org/dist/v${PV}/node-v${PV}-linux-x64.tar.xz"
SRC_URI[sha256sum] = "2f2c0da162318f0de47665410c7c8c2ed3d36c8f3105de4bbc61176c70a7cbf2"

S = "${UNPACKDIR}/node-v${PV}-linux-x64"

inherit native

prefix = "/usr"
exec_prefix = "/usr"
bindir = "${prefix}/bin"
libdir = "${prefix}/lib"

do_install() {
    install -d ${D}${bindir}
    install -d ${D}${libdir}/node_modules

    install -m 0755 ${S}/bin/node ${D}${bindir}/node

    cp -a ${S}/lib/node_modules/npm ${D}${libdir}/node_modules/

    ln -sf ../lib/node_modules/npm/bin/npm-cli.js ${D}${bindir}/npm
    ln -sf ../lib/node_modules/npm/bin/npx-cli.js ${D}${bindir}/npx
}

SYSROOT_DIRS += "${libdir}/node_modules"
