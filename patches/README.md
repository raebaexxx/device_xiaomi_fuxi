# frameworks/base patches

These patches are applied to `frameworks/base` by `vendorsetup.sh` when
`build/envsetup.sh` is sourced. They are kept in the device tree so that a
`repo sync` which resets `frameworks/base` cannot silently drop them.

If `repo sync` refuses to update `frameworks/base` because the patch is
present in the working tree, revert it first:

```sh
git -C frameworks/base checkout -- .
```

Then sync as usual and source `build/envsetup.sh` again; the patch is
re-applied automatically.

## Patch list

- `0001-SystemUI-camera-gesture-component.patch` — adds
  `config_cameraGestureComponent` to SystemUI and pins
  `com.android.camera/.Camera` in the fuxi overlay, so the lock-screen camera
  shortcut launches MiuiCamera directly instead of opening the resolver
  between `.Camera` and `.AssistantCamera`.