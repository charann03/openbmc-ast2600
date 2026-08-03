FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

ITEMS += "\
    ahb/usb@1e6a3000/lstp-mcu@1/interface@2/channel@2/temp-sensor@48.conf \
    "

ENVS = "obmc/hwmon/{0}"
SYSTEMD_ENVIRONMENT_FILE:${PN}:append:evb-ast2600-obmf = " ${@compose_list(d, 'ENVS', 'ITEMS')}"
