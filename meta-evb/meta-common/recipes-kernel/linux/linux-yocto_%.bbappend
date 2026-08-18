FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append = " \
    file://0001-mctp-serial-Reset-receive-state-after-frame-errors.patch \
"
