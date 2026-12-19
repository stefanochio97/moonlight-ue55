#!/bin/bash
# Runs once, very early, via systemd.run in cmdline.txt. Network is not up yet:
# it only registers a one-shot service that installs Moonlight once Wi-Fi is up.
BOOT=/boot/firmware
cat > /etc/systemd/system/moonlight-setup.service <<UNIT
[Unit]
Description=One-time Moonlight install
Wants=network-online.target
After=network-online.target
ConditionPathExists=$BOOT/moonlight-setup.sh

[Service]
Type=oneshot
ExecStart=/bin/bash $BOOT/moonlight-setup.sh
TimeoutStartSec=1800

[Install]
WantedBy=multi-user.target
UNIT
systemctl enable moonlight-setup.service
sed -i 's| systemd\.run=[^ ]*||g; s| systemd\.run_success_action=[^ ]*||g; s| systemd\.unit=kernel-command-line\.target||g' $BOOT/cmdline.txt
rm -f $BOOT/moonlight-firstboot.sh
exit 0
