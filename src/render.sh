#!/bin/bash
# SPDX-License-Identifier: CC-BY-SA-3.0
# Renders the PNGs in theme/ from the SVG sources. Needs python3 and qml6 (Qt 6 with the svg image plugin).
set -e
cd "$(dirname "$0")/.." #"
export QT_QPA_PLATFORM=offscreen

LOGO_WIDTH=288
LOGO_HEIGHT=247
THROBBER_SIZE=64

work=$(mktemp -d /tmp/plymouth-theme-nemo-render.XXXXXX)
python3 src/throbber.py "$work"
rm -f theme/throbber-*.png
for svg in "$work"/throbber-*.svg; do
    qml6 src/svg2png.qml -- "$svg" "$PWD/theme/$(basename "$svg" .svg).png" $THROBBER_SIZE $THROBBER_SIZE
done
rm -r "$work"

qml6 src/svg2png.qml -- "$PWD/src/nemo-logo.svg" "$PWD/theme/watermark.png" $LOGO_WIDTH $LOGO_HEIGHT
