SRCREV = "5dd46dd2b5ea89e17f627ea9e2ad1743deb20b22"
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

