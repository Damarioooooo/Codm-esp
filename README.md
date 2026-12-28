# iOS Visual Overlay Demo

This repository contains standalone iOS visual demonstrations using synthetic sample data only.

## Products

- `CODMVisualDemo`: the existing SwiftUI demo.
- `ESPVisualOverlay`: an Objective-C++ UIKit/CoreGraphics dynamic library that exports `ESPOverlayView`.

The Objective-C++ view draws fixed, synthetic sample markers and cycles between sample scenes when tapped. It does not attach to, inspect, read memory from, or interact with Call of Duty: Mobile or any other game. It contains no game hooks, process injection, memory scanning, live-player discovery, aim assistance, or anti-cheat bypass.

## Build

GitHub Actions builds the `ESPVisualOverlay` iOS dynamic product on a macOS 26 runner. Open the latest successful workflow run and download the `ESPVisualOverlay-iOS-macos-26` artifact. The artifact contains the Xcode product output (normally a framework bundle for an iOS dynamic library product).

This is a reusable standalone UI component, not an app or game-injectable modification. To display it in an app, the app must link and embed the generated framework and create an `ESPOverlayView` instance in its own view controller.
