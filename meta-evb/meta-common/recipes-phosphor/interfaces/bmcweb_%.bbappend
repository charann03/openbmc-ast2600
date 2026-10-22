SRCREV = "fb09f3ae9fbde7712deea2dc864b2ef9335631d3"
SRC_URI = "git://git.gitlab.arm.com/server_management/bmcweb.git;branch=fvp_devel;protocol=https"

PACKAGECONFIG:append = " \
    redfish-dump-log \
"

EXTRA_OEMESON:append = " \
  -Dhttp2=disabled \
  -Dinsecure-enable-redfish-query=enabled \
  -Docp-ras-api=enabled \
  -Dtls-profile=intermediate \
"

