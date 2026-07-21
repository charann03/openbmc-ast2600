SUMMARY = "SPDM Stack"
DESCRIPTION = "Implementation of the SPDM specification for secure authentication and attestation"

FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI = " \
    git://github.com/openbmc/spdm.git;branch=main;protocol=https \
    file://0001-requester-Add-MCTP-SPDM-sessions.patch \
    file://0002-requester-Cache-signed-measurement-evidence.patch \
    file://0003-spdmd-export-runtime-MCTP-endpoint-discovery-over-D-.patch \
"
SRCREV = "a4ac163ddcbd7e07d1ed3bbfcbb8eb5a46db8cee"

PV = "1.0+git${SRCPV}"
PR = "r1"

LICENSE = "Apache-2.0"
LIC_FILES_CHKSUM = "file://LICENSE;md5=e3fc50a88d0a364313df4b21ef20c29e"

inherit meson pkgconfig systemd

DEPENDS = " \
    systemd \
    sdbusplus \
    phosphor-dbus-interfaces \
    libspdm \
    phosphor-logging \
"

SYSTEMD_SERVICE:${PN} += "spdmd.service"

PACKAGECONFIG ?= " \
    ${@bb.utils.contains('DISTRO_FEATURES', 'ptest', 'ptest', '', d)} \
"

PACKAGECONFIG[ptest] = "-Dtests=enabled,-Dtests=disabled,gtest"
