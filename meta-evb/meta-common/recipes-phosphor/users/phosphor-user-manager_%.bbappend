FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

PREDEFINED_GROUPS:append = ",redfishhi"

inherit useradd

GROUPADD_PACKAGES:append = " ${PN}"
GROUPADD_PARAM:${PN}:append = " ; -r redfishhi "

SRC_URI += "file://0001-Add-new-group-for-Redfish-bootstrap-account.patch"

