DEPENDS:append = " inventory-cleanup"

PACKAGECONFIG:append:evb-ast2600-obmf = " associations"
FILESEXTRAPATHS:prepend:evb-ast2600-obmf := "${THISDIR}/${PN}:"
SRC_URI:append:evb-ast2600-obmf = " file://associations.json"

do_install:append:evb-ast2600-obmf() {
    install -d ${D}${base_datadir}

    install -m 0755 ${UNPACKDIR}/associations.json ${D}${base_datadir}
}
