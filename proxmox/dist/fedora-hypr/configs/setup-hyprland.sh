#!/bin/sh

set -eu

# hyprland is not in the Fedora 45 repos; dnf5-plugins provides "dnf copr"
dnf -y install dnf5-plugins
dnf -y copr enable ashbuk/Hyprland-Fedora

dnf -y install \
    hyprland kitty \
    mesa-dri-drivers dejavu-sans-fonts dejavu-sans-mono-fonts \
    greetd gtkgreet cage \
    pipewire pipewire-pulseaudio wireplumber

# greeter on vt1: gtkgreet inside cage, session command start-hyprland
printf '%s\n' \
    '[terminal]' \
    'vt = 1' \
    '' \
    '[default_session]' \
    'command = "cage -s -- gtkgreet --command start-hyprland"' \
    'user = "greetd"' \
    > /etc/greetd/config.toml

# greetd is only started by graphical.target; the kickstart installs to multi-user.target
systemctl enable greetd.service
systemctl set-default graphical.target

dnf clean all
