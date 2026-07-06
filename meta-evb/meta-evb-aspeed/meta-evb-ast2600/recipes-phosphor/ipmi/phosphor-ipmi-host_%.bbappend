FILESEXTRAPATHS:append := ":${THISDIR}/${PN}"

SERIAL_DEVICE:evb-ast2600 = "ttyS2"

PACKAGECONFIG:remove = "transport-null"
PACKAGECONFIG:append = " \
    arm-sbmr \
"

PACKAGECONFIG:append:evb-ast2600 = " \
    transport-serial \
"

PACKAGECONFIG:append:evb-ast2600-obmf = " \
    transport-lstp \
"

SRC_URI:append:evb-ast2600-obmf = " \
    file://lstpbridge.service \
    file://80-ipmi-bridge-ipmi-lstp0.rules \
"

do_install:append:evb-ast2600-obmf() {
    install -m 0644 ${UNPACKDIR}/lstpbridge.service ${D}${systemd_system_unitdir}

    install -d ${D}${sysconfdir}/udev/rules.d
    install -m 0644 ${UNPACKDIR}/80-ipmi-bridge-ipmi-lstp0.rules ${D}${sysconfdir}/udev/rules.d/
}

FILES_${PN}:append:evb-ast2600-obmf = "${sysconfdir}/udev/rules.d/80-ipmi-bridge-ipmi-lstp0.rules"
