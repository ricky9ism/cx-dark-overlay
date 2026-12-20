# CX Dark Overlay

A dark theme for [CX File Explorer](https://play.google.com/store/apps/details?id=com.cxinventor.file.explorer),
which has never shipped one. This is a KernelSU/Magisk module containing a
static Runtime Resource Overlay (RRO) that recolors CX's own resources.
The CX app itself is not modified, repacked, or redistributed.

Tested with CX File Explorer 2.8.3 on a Galaxy S22 Ultra (SM-S908B),
Android 16, KernelSU Next.

## Screenshot

<img src="cx-file-explorer-dark-theme.jpg" alt="CX File Explorer dark theme using CX Dark Overlay" width="360">

## Requirements

- A rooted phone with KernelSU or Magisk
- CX File Explorer installed

## Install

1. Download `CXDarkOverlay-v3.6.zip` from Releases.
2. Install it as a module in KernelSU/Magisk and reboot.
3. **Important (KernelSU):** open KernelSU, find **Cx File Explorer** in the
   app list, open its App Profile, switch it from **Default** to **Custom**,
   and make sure **Umount modules** is **off**. With the default profile,
   KernelSU hides module mounts from the app, so the overlay never loads
   and CX stays white. Force-stop and reopen CX after changing this.

To remove the theme, disable or uninstall the module and reboot.

## How it works

The module mounts a small overlay APK at `/product/overlay`. The overlay
targets `com.cxinventor.file.explorer` and maps 248 of its resources:
colors, a few color selectors and drawables, the Settings preference
layouts, and the text-input styles, all with dark values. An explicit
Android 11+ `resourcesMap` is used because name-matching alone did not
apply on Android 16.

Two hard-won lessons are baked into the source:

- Overlay resources must not reference CX's internal resource or attribute
  IDs; doing so crashes CX. The replacement layouts and styles here are
  standalone, using only framework IDs/attributes and literal colors.
- CX's theme chain inherits `android:textColorPrimary` from the framework
  light theme, so Settings and textbox text cannot be fixed by color
  overlays alone. That is why the preference layouts and EditText styles
  are overlaid directly.

The module's Action button prints diagnostics (`cmd overlay list/dump`,
the idmap, and recent idmap logcat lines) to help debug other devices.

## Build

Requires JDK 17 and the Android SDK (platform android-34, build-tools
34.0.0). Then:

```sh
./build.sh
```

This produces `CXDarkOverlay-v3.6.zip`. The `stub/` directory is a
build-time-only stub carrying CX's public resource IDs so references
resolve; it is not shipped in the module.

## Known issue

The built-in text editor stays dark-on-dark: CX uses the Sora code editor
with a light color scheme hardcoded in code, which a resource overlay
cannot reach. The app name in Settings > Default apps also stays dark,
because its layout takes the light theme's primary text color directly.
Everything else (file lists, Settings, dialogs, Open with, text input
boxes, checkboxes, copy progress, install dialog) is dark and readable.

## Disclaimer

Unofficial community project. Not affiliated with or endorsed by the
developer of CX File Explorer. Use at your own risk; a CX update may
change resource names and require an overlay update.

## License

MIT. See [LICENSE](LICENSE).
