FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

inherit systemd

SRC_URI:append = " \
  file://mctp-local.service \
  file://mctpd.conf \
  file://run_mctp_usb.sh \
  file://run_mctp_i2c.sh \
  file://run_mctp_i3c.sh \
  file://cap-net-raw.conf \
"

SRC_URI:append:evb-ast2600-obmf = " \
  file://mctp-local-obmf.service \
  file://run_mctp_usb_obmf.sh \
"

SYSTEMD_SERVICE:${PN} += "mctp-local.service"

FILES:${PN}:append = " \
    ${sysconfdir}/mctpd.conf \
    ${systemd_system_unitdir}/mctpd.service.d/cap-net-raw.conf \
    ${bindir}/*.sh \
"

do_install:append() {
    install -m 0644 ${UNPACKDIR}/mctp-local.service ${D}${systemd_system_unitdir}/mctp-local.service

    install -d ${D}${sysconfdir}
    install -m 0644 ${UNPACKDIR}/mctpd.conf ${D}${sysconfdir}/mctpd.conf

    install -d ${D}${systemd_system_unitdir}/mctpd.service.d
    install -m 0644 ${UNPACKDIR}/cap-net-raw.conf ${D}${systemd_system_unitdir}/mctpd.service.d/cap-net-raw.conf

    install -d ${D}${bindir}
    install -m 0755 ${UNPACKDIR}/run_*.sh ${D}${bindir}/
}

do_install:append:evb-ast2600-obmf() {
    install -m 0644 ${UNPACKDIR}/mctp-local-obmf.service ${D}${systemd_system_unitdir}/mctp-local.service
}
