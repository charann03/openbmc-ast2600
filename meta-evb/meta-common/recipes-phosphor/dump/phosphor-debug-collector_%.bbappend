SRC_URI += "git://git.gitlab.arm.com/server_management/phosphor-debug-collector.git;branch=fvp_devel;protocol=https"
SRC_URI:remove = "git://github.com/openbmc/phosphor-debug-collector;branch=master;protocol=https"
SRCREV = "47c5a4cffde0c7a285a86ae92fe6b31a88196ffa"

PACKAGECONFIG[arm-dumps-extension] = " \
       -Darm-dumps-extension=enabled, \
       -Darm-dumps-extension=disabled  \
"

