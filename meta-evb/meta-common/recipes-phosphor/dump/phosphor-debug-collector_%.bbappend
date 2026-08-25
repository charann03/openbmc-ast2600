SRC_URI += "git://git.gitlab.arm.com/server_management/phosphor-debug-collector.git;branch=fvp_devel;protocol=https"
SRC_URI:remove = "git://github.com/openbmc/phosphor-debug-collector;branch=master;protocol=https"
SRCREV = "dfcf41af6fd491ca0658376f3bc8920666549919"

PACKAGECONFIG[arm-dumps-extension] = " \
       -Darm-dumps-extension=enabled, \
       -Darm-dumps-extension=disabled  \
"

