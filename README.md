# Kayoko

## Modern Tweaks build

This is [Modern Tweaks](https://mtweak.dev/)'s fork of **[kissalexandra/Kayoko (archived)](https://github.com/kissalexandra/Kayoko)**, by Alexandra Aurora Göttlicher. All credit for the tweak goes to its authors; this fork only makes it work on iOS 27. It was tried on iOS 27.2.1 in [Carryseed](https://carryseed.com/) on an iPhone 14 and an iPhone Duo.

Get it from the package source **https://mtweak.dev/repo/** (rootless and RootHide), or build it with Theos: `make package THEOS_PACKAGE_SCHEME=rootless FINALPACKAGE=1`, or for RootHide with [RootHide's Theos](https://github.com/roothide/theos) and `THEOS_PACKAGE_SCHEME=roothide`. More: https://mtweak.dev/tweaks/kayoko/

What this fork changes:

- The daemon `kayokod` reads the pasteboard and keeps the history. Since iOS 16 SpringBoard may no longer read what apps copy; the daemon may, by its entitlements. It runs as `mobile`.
- The history panel lives in a window of its own: iOS 27's SpringBoard has no status bar window to put it in.
- History, Copy and Paste show on the number keyboard of iOS 27 (the keyboard plane is now called `first-alternate`), and choosing a prediction-bar suggestion is followed on iOS 27 too.
- Paste goes only to a focused text field of the app in front, so the panel no longer pastes into Spotlight by itself.
- libSandy is optional; the history is kept in `/var/mobile/Library/codes.aurora.kayoko/` on rootless and RootHide devices.
- RootHide builds use the iOS 16.5 SDK too (`Makefile`).

The license is the original's. Report problems with this build at https://github.com/moderntweaks/Kayoko/issues, not to the original authors.

---

Clipboard manager for iOS.

## Preview
<img src="Preview.png" alt="Preview" />

## Installation
1. Download the latest `deb` from the [releases](https://github.com/AlexandraAurora/Kayoko/releases)
2. Install the `deb` using your preferred method

## Compatibility
iPhone, iPad (partially) and iPod touch running iOS/iPadOS 14-15.

## Compiling
  - [Theos](https://theos.dev/) is required to compile the project
  - Edit the root `Makefile` to use your Theos SDK

## License
[GPL-3.0](https://github.com/AlexandraAurora/Kayoko/blob/main/COPYING)
