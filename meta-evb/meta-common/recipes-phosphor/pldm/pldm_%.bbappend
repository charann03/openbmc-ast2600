FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

DEPENDS += "libcper"

SRC_URI = "git://git.gitlab.arm.com/server_management/pldm.git;branch=fvp_devel;protocol=https"
SRCREV = "57ef31833aa3cae9cbf18a6441d81810245edaf2"

PACKAGECONFIG[oem-arm] = "-Doem-arm=enabled, -Doem-arm=disabled"

