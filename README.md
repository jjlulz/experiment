# Clock — iOS 12 Glass Port

This project restores the original Clock.x implementation and includes the shared
Liquid Glass sources required by it.

## Included
- Original glyph-path clock mask generation and shared mask transport.
- Original live-backdrop integration and Clock host registry.
- Legacy `SBFLockScreenDateView` path for iOS 12.
- Runtime-guarded `CSProminentTimeView` hook for newer systems.
- Runtime-safe `CALayer.cornerCurve` access: iOS 12 falls back to its standard
  corner rendering; newer systems can retain continuous corners.
- Shared preference and notification support.

## Build
```sh
make clean
make package FINALPACKAGE=1
```

The target is arm64 and iOS 12.0+. The included GitHub Actions workflow builds
on macOS and installs `ldid`.

## Important rendering dependency
`LGLiveBackdropView` asks Core Animation for the registered filter type
`dylv.liquidglass.clock`. These sources attach and configure that filter, but do
not implement/register the underlying private CAFilter shader. The filter must
be supplied by the compatible Liquid Glass filter provider already installed
on the device. If that provider does not register the filter on iOS 12, the
clock's glyph mask and backdrop view can exist while true refraction does not
render. This is distinct from a compile failure.

## Preferences
The shared framework reads the Liquid Glass preference domain
`dylv.liquidassprefs` and Clock-prefixed keys through `LG_prefBool`,
`LG_prefFloat`, and `LG_prefString`. The Clock host must be enabled there.
No separate preferences bundle is included in this source archive.

## Runtime testing
Test on a spare device or with a way to disable the tweak. If SpringBoard
enters Safe Mode, disable `com.jjlulz.clockios12` from the package manager or
remove its `Clock.plist` and `Clock.dylib` from
`/Library/MobileSubstrate/DynamicLibraries/`.
