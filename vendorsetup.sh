#!/bin/bash
# Keep device-specific framework changes alive across repo sync.
#
# Patches in patches/ are applied to the corresponding framework repo when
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

# Keep the KernelSU-Next submodule's git history intact.
# A shallow submodule makes `git rev-list --count HEAD` return 1, which
# compiles KSU_VERSION as 30001 and drops the version tag (v0.0.0).
# `repo sync` can recreate the shallow clone, so repair it before building.
_fuxi_fix_ksu_shallow() {
    local ksu="$_fuxi_top/kernel/xiaomi/sm8550/KernelSU-Next"

    if [ ! -e "$ksu/.git" ]; then
        return 0
    fi
    if [ "$(git -C "$ksu" rev-parse --is-shallow-repository 2>/dev/null)" != "true" ]; then
        return 0
    fi

    echo "fuxi: KernelSU-Next is shallow, fetching full history..."
    if git -C "$ksu" fetch --unshallow --tags; then
        echo "fuxi: KernelSU-Next unshallowed ($(git -C "$ksu" rev-list --count HEAD 2>/dev/null) commits)"
    else
        echo "fuxi: WARNING: failed to unshallow KernelSU-Next; KSU version will be wrong" >&2
    fi
}

_fuxi_fix_ksu_shallow

if [ -d "$_fuxi_patches" ]; then
    _fuxi_apply_patch "frameworks/base" "$_fuxi_patches/0001-SystemUI-camera-gesture-component.patch"
fi

unset _fuxi_top _fuxi_patches
