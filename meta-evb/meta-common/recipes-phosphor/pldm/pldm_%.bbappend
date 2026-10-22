FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

DEPENDS += "libcper"

SRC_URI = "git://git.gitlab.arm.com/server_management/pldm.git;branch=fvp_devel;protocol=https"
SRCREV = "d69d1ad8c9ae150ef48c8f30f01ae1dab69159dd"

PACKAGECONFIG[oem-arm] = "-Doem-arm=enabled, -Doem-arm=disabled"

