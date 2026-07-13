FILESEXTRAPATHS:append := ":${THISDIR}/${PN}"

OBMC_CONSOLE_HOST_TTY:evb-ast2600 = "ttyS1"
OBMC_CONSOLE_HOST_TTY:evb-ast2600-obmf = "ttyLSTP0"

SRC_URI:append:evb-ast2600 = " \
    file://server.ttyS1.conf \
    file://80-obmc-console-ttyS1-uart.rules \
"

SRC_URI:append:evb-ast2600-obmf = " \
    file://server.ttyLSTP0.conf \
    file://80-obmc-console-ttyLSTP0-uart.rules \
"

do_install:append() {
    install -d ${D}${sysconfdir}/udev/rules.d
    install -m 0644 ${UNPACKDIR}/*.rules ${D}${sysconfdir}/udev/rules.d/
}

FILES_${PN}:evb-ast2600 = "${sysconfdir}/udev/rules.d/80-obmc-console-ttyS1-uart.rules"
FILES_${PN}:evb-ast2600-obmf = "${sysconfdir}/udev/rules.d/80-obmc-console-ttyLSTP0-uart.rules"
