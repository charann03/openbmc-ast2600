FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"
SRCREV = "a4ac163ddcbd7e07d1ed3bbfcbb8eb5a46db8cee"

SRC_URI += " \
    file://0001-requester-Add-MCTP-SPDM-sessions.patch \
    file://0002-requester-Cache-signed-measurement-evidence.patch \
    file://0003-spdmd-export-runtime-MCTP-endpoint-discovery-over-D-.patch \
    file://0004-requester-Include-VCA-in-signed-measurements.patch \
    file://0005-requester-Export-PEM-certificate-chains-leaf-first.patch \
"

