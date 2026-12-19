#!/bin/sh

set -eu

# elogind and polkit-elogind, community repo, udev; starts and enables cgroups and dbus
setup-wayland-base

apk add --no-cache \
    hyprland hyprland-wallpapers xwayland \
    mesa-dri-gallium font-dejavu kitty \
    greetd greetd-gtkgreet \
    openrc-user-pam dbus-daemon-launch-helper \
    pipewire pipewire-pulse wireplumber

# setup-wayland-base only enables cgroups and dbus
rc-update add elogind default

# greeter on vt7: gtkgreet inside cage, session command start-hyprland
printf '%s\n' \
    '[terminal]' \
    'vt = 7' \
    '' \
    '[default_session]' \
    'command = "cage -s -- gtkgreet --command start-hyprland"' \
    'user = "greetd"' \
    > /etc/greetd/config.toml

rc-update add greetd default
