#!/bin/bash
# One-time install of Moonlight on the Pi, then reboot into it. Log: /boot/firmware/moonlight-setup.log
BOOT=/boot/firmware
exec >>"$BOOT/moonlight-setup.log" 2>&1
set -x
date
U=stefano
H=/home/$U
CODENAME=$(. /etc/os-release; echo "$VERSION_CODENAME")

for i in $(seq 1 60); do ping -c1 -W2 dl.cloudsmith.io >/dev/null && break; sleep 5; done

apt-get update
apt-get install -y curl ca-certificates
for d in raspbian debian; do
  curl -1sLf 'https://dl.cloudsmith.io/public/moonlight-game-streaming/moonlight-qt/setup.deb.sh' \
    | distro=$d codename=$CODENAME bash && apt-get install -y moonlight-qt && break
done
dpkg -s moonlight-qt >/dev/null || { echo "MOONLIGHT INSTALL FAILED"; exit 1; }

# Start Moonlight full screen when the desktop starts (autologin to the desktop).
raspi-config nonint do_boot_behaviour B4 || true
mkdir -p "$H/.config/autostart" "$H/.config/Moonlight Game Streaming Project"
cat > "$H/.config/autostart/moonlight.desktop" <<DESK
[Desktop Entry]
Type=Application
Name=Moonlight
Exec=moonlight-qt
X-GNOME-Autostart-enabled=true
DESK
CONF="$H/.config/Moonlight Game Streaming Project/Moonlight.conf"
if [ ! -f "$CONF" ]; then
cat > "$CONF" <<CFG
[General]
width=1920
height=1080
fps=60
bitrate=20000
CFG
fi

# SSH key from the PC, so it can be fixed remotely later.
if [ -f "$BOOT/pc_ssh_key.pub" ]; then
  mkdir -p "$H/.ssh"; cat "$BOOT/pc_ssh_key.pub" >> "$H/.ssh/authorized_keys"
  chmod 700 "$H/.ssh"; chmod 600 "$H/.ssh/authorized_keys"; rm -f "$BOOT/pc_ssh_key.pub"
fi
chown -R $U:$U "$H/.config" "$H/.ssh" 2>/dev/null

mv "$BOOT/moonlight-setup.sh" "$BOOT/moonlight-setup.done"
systemctl disable moonlight-setup.service
echo "DONE"; date
reboot
