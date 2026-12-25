#!/bin/sh

set -eu

# ensure the community repo is enabled (docker lives there)
sed -i '/^#.*\/community$/s/^#//' /etc/apk/repositories

apk update
apk add --no-cache \
    curl bash doas make \
    openssh-server-pam

# sshd refuses key logins for locked accounts unless PAM is used
mkdir -p /etc/ssh/sshd_config.d
printf 'UsePAM yes\n' > /etc/ssh/sshd_config.d/10-pam.conf

# wheel may run commands as root without a password
printf 'permit nopass :wheel\n' > /etc/doas.d/20-wheel.conf

rc-update add cgroups boot
