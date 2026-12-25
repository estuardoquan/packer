#!/bin/sh

set -eu

# GNOME desktop group from the Fedora repos; mesa-dri-drivers provides the GL drivers
dnf -y group install gnome-desktop
dnf -y install mesa-dri-drivers 

# gdm is only started by graphical.target; the kickstart installs to multi-user.target
systemctl enable gdm.service
systemctl set-default graphical.target

dnf clean all
