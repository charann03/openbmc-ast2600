FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

DEPENDS += "libcper"

SRC_URI = "git://git.gitlab.arm.com/server_management/pldm.git;branch=fvp_devel;protocol=https"
SRCREV = "e91ab10b6587da72c644d078d17e2bdc21ee93fa"

PACKAGECONFIG[oem-arm] = "-Doem-arm=enabled, -Doem-arm=disabled"

