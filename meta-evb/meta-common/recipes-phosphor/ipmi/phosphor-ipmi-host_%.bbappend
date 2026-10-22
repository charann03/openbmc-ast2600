FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

# remove xyz.openbmc_project.Ipmi.Internal.SoftPowerOff.service
SOFT_SVC = ""
SOFT_TGTFMT = ""
SOFT_FMT = ""

RDEPENDS:${PN}:remove = "phosphor-watchdog"

PACKAGECONFIG[transport-lstp] = "-Dtransport-implementation=lstp,,,,,transport-null"

FILES:${PN} += " ${systemd_system_unitdir}/lstpbridge.service"
SYSTEMD_SERVICE:${PN} += "${@bb.utils.contains('PACKAGECONFIG', 'transport-lstp', \
                                               'lstpbridge.service', \
                                               '', d)}"

OBMC_ORG_IPMI_OEM_PROVIDERS = "arm"
SRC_URI += " \
    file://0001-Support-Redfish-Host-Interface-commands.patch \
    file://0002-Add-IPMI-Arm-OEM-Command.patch \
    file://0003-meta-evb-meta-evb-arm-Add-Send-Platform-Error-Record.patch \
    file://0004-Support-IPMI-USB-LSTP-Transport.patch \
"

