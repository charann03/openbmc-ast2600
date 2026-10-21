FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

inherit systemd

SRC_URI:append = " \
  file://mctp-local.service \
  file://mctpd.conf \
  file://cap-net-raw.conf \
"

SYSTEMD_SERVICE:${PN} += "mctp-local.service"


FILES:${PN}:append = " \
    ${sysconfdir}/mctpd.conf \
    ${systemd_system_unitdir}/mctpd.service.d/cap-net-raw.conf \
"

do_install:append() {
    install -m 0644 ${UNPACKDIR}/mctp-local.service ${D}${systemd_system_unitdir}/

    install -d ${D}${sysconfdir}
    install -m 0644 ${UNPACKDIR}/mctpd.conf ${D}${sysconfdir}/mctpd.conf

    install -d ${D}${systemd_system_unitdir}/mctpd.service.d
    install -m 0644 ${UNPACKDIR}/cap-net-raw.conf ${D}${systemd_system_unitdir}/mctpd.service.d/cap-net-raw.conf
}

