#!/bin/bash
# SPDX-License-Identifier: CC-BY-SA-3.0
# Checks that theme/ has what the two-step plugin needs.
cd "$(dirname "$0")/../theme" || exit 1
failed=0

function fail() {
    echo "FAIL: $*"
    failed=1
}

grep -qx 'ModuleName=two-step' nemo.plymouth || fail "nemo.plymouth: ModuleName is not two-step"
grep -qx 'ImageDir=/usr/share/plymouth/themes/nemo' nemo.plymouth || fail "nemo.plymouth: wrong ImageDir"
grep -qx 'Theme=nemo' plymouthd.defaults || fail "plymouthd.defaults: Theme is not nemo"

for image in watermark.png throbber-*.png; do
    file "$image" | grep -q 'PNG image data, .*RGBA' || fail "$image: not an RGBA PNG"
done

count=$(ls throbber-*.png | wc -l)
[ "$count" -ge 2 ] || fail "fewer than 2 throbber frames"
for number in $(seq 1 "$count"); do
    [ -f "$(printf 'throbber-%04d.png' "$number")" ] || fail "throbber frame $number missing"
done

[ $failed = 0 ] && echo "OK: $count throbber frames"
exit $failed
