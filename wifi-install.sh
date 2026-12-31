#!/bin/sh
# Install the same Ubuntu Noble packages into the generic ISO root and provider.
set -eu
cd /tmp/hedgehog-wifi
while read -r digest path; do
    printf '%s  %s\n' "$digest" "${path##*/}" | sha256sum -c -
done <wifi.lock
test "$(dpkg --print-architecture)" = amd64
. /etc/os-release
test "$ID" = ubuntu && test "$VERSION_ID" = 24.04
export DEBIAN_FRONTEND=noninteractive
dpkg --install ./*.deb
# Only configure wireless when a site supplies a profile. Do not start a second supplicant.
systemctl --root=/ disable wpa_supplicant.service
for exe in wpa_supplicant wpa_cli iw rfkill ethtool; do
    bin=$(command -v "$exe")
    test -x "$bin"
    if ldd "$bin" | grep -q 'not found'; then exit 1; fi
done
wpa_supplicant -v
wpa_supplicant -h | grep nl80211
iw --version
rfkill --version
test -n "$(find /usr/lib/modules -name 'mt7925e.ko*' -print -quit)"
test -n "$(find /usr/lib/firmware/mediatek/mt7925 -name 'WIFI_RAM_CODE_MT7925*' -print -quit)"
