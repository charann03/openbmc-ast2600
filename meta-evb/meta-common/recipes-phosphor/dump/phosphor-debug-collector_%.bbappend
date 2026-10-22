SRC_URI += "git://git.gitlab.arm.com/server_management/phosphor-debug-collector.git;branch=fvp_devel;protocol=https"
SRC_URI:remove = "git://github.com/openbmc/phosphor-debug-collector;branch=master;protocol=https"
SRCREV = "4bea28d6578ab29d34ea9950f973b447fd9072ae"

PACKAGECONFIG[arm-dumps-extension] = " \
       -Darm-dumps-extension=enabled, \
       -Darm-dumps-extension=disabled  \
"

