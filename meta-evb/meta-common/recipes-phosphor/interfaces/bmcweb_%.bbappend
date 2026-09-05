SRCREV = "28834e0e6543e768006b0a0fb274f4463e532866"
SRC_URI = "git://git.gitlab.arm.com/server_management/bmcweb.git;branch=fvp_devel;protocol=https"

PACKAGECONFIG:append = " \
    redfish-dump-log \
"

EXTRA_OEMESON:append = " \
  -Dhttp2=disabled \
  -Dinsecure-enable-redfish-query=enabled \
  -Docp-ras-api=enabled \
"

