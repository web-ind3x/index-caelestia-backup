# Optional hardware tweaks

`lid.conf.example`: for laptops whose suspend-on-lid-close is ignored, copy to
`/etc/systemd/logind.conf.d/lid.conf` and reboot. Not applied automatically.

Custom monitor layouts go in `~/.config/hypr/monitors.conf` (see Hyprland docs);
by default jone OS uses `mode = preferred` on any connected display.
