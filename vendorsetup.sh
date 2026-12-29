#!/bin/bash
# Keep device-specific framework changes alive across repo sync.
#
# Patches in patches/ are applied to the corresponding framework repos when
# build/envsetup.sh is sourced. If a change is already present (committed or
# in the working tree), nothing is done.

_fuxi_top="$(gettop 2>/dev/null || pwd)"
_fuxi_patches="$_fuxi_top/device/xiaomi/fuxi/patches"

_fuxi_apply_patch() {
    local repo="$1"
    local patch="$2"
    local name

    name="$(basename "$patch")"
    if [ ! -d "$_fuxi_top/$repo/.git" ] && [ ! -f "$_fuxi_top/$repo/.git" ]; then
        return 0
    fi
    if git -C "$_fuxi_top/$repo" apply --reverse --check "$patch" >/dev/null 2>&1; then
        echo "fuxi: $name already applied to $repo"
    elif git -C "$_fuxi_top/$repo" apply --check "$patch" >/dev/null 2>&1; then
        git -C "$_fuxi_top/$repo" apply "$patch"
        echo "fuxi: applied $name to $repo"
    else
        echo "fuxi: WARNING: $name does not apply to $repo" >&2
        echo "fuxi: rebase the patch manually, then re-run source build/envsetup.sh" >&2
    fi
}

if [ -d "$_fuxi_patches" ]; then
    _fuxi_apply_patch "frameworks/base" "$_fuxi_patches/0001-SystemUI-camera-gesture-component.patch"
    _fuxi_apply_patch "frameworks/av" "$_fuxi_patches/0002-DolbyAtmos-keep-DAP-effects-unsuspendable.patch"
fi

unset _fuxi_top _fuxi_patches
