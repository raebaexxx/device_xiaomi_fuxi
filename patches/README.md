# Framework patches

These patches are applied by `vendorsetup.sh` when `build/envsetup.sh` is
sourced. They are kept in the device tree so that a `repo sync` which resets
the framework repositories cannot silently drop them.

If `repo sync` refuses to update a repository because the patch is present in
the working tree, revert it first:

```sh
git -C frameworks/base checkout -- .
git -C frameworks/av checkout -- .
```

Then sync as usual and source `build/envsetup.sh` again; the patches are
re-applied automatically.

## Patch list

- `0001-SystemUI-camera-gesture-component.patch` — adds
  `config_cameraGestureComponent` to SystemUI and pins
  `com.android.camera/.Camera` in the fuxi overlay, so the lock-screen camera
  shortcut launches MiuiCamera directly instead of opening the resolver
  between `.Camera` and `.AssistantCamera`.
- `0002-DolbyAtmos-keep-DAP-effects-unsuspendable.patch` — keeps Dolby Atmos
  DAP/SW/offload effects out of AudioFlinger's suspend list so Dolby audio is
  not muted when the framework suspends effects.
