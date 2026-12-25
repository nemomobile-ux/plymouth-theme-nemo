# plymouth-theme-nemo

Boot splash for Nemo Mobile: the Nemo logo on black and the four-dot spinner of the Manjaro-era images.

- `theme/` - what the package installs to `/usr/share/plymouth/themes/nemo` (two-step plugin)
- `src/` - logo SVG, spinner generator and `render.sh`, which renders the PNGs in `theme/` (needs python3 and qml6)
- `tests/check-theme.sh` - checks the theme files; CI runs it

Try it on a device without rebooting:

    plymouth-set-default-theme nemo
    plymouthd --debug --tty=/dev/tty1 && plymouth show-splash
    sleep 10; plymouth quit
