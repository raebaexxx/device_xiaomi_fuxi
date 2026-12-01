#!/bin/bash
# Keep device-specific frameworks/base changes alive across repo sync.
#
# Patches in patches/ are applied to frameworks/base when build/envsetup.sh is
# sourced. If the change is already present (committed or in the working tree),
# nothing is done.

_fuxi_top="$(gettop 2>/dev/null || pwd)"
_fuxi_fwb="$_fuxi_top/frameworks/base"
_fuxi_patches="$_fuxi_top/device/xiaomi/fuxi/patches"

if [ -d "$_fuxi_fwb" ] && [ -d "$_fuxi_patches" ]; then
    for _fuxi_patch in "$_fuxi_patches"/*.patch; do
        [ -f "$_fuxi_patch" ] || continue
        _fuxi_name="$(basename "$_fuxi_patch")"
        if git -C "$_fuxi_fwb" apply --reverse --check "$_fuxi_patch" >/dev/null 2>&1; then
            echo "fuxi: $_fuxi_name already applied to frameworks/base"
        elif git -C "$_fuxi_fwb" apply --check "$_fuxi_patch" >/dev/null 2>&1; then
            git -C "$_fuxi_fwb" apply "$_fuxi_patch"
            echo "fuxi: applied $_fuxi_name to frameworks/base"
        else
            echo "fuxi: WARNING: $_fuxi_name does not apply to frameworks/base" >&2
            echo "fuxi: rebase the patch manually, then re-run source build/envsetup.sh" >&2
        fi
    done
fi

unset _fuxi_top _fuxi_fwb _fuxi_patches _fuxi_patch _fuxi_name