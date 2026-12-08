# Flutter Dice Roller

A simple Flutter app that displays a dice and allows users to roll it by tapping a button.

## Features
- Interactive dice rolling with random results (1-6)
- Visual dice images that update based on roll results
- Clean, minimal UI with styled button

## Getting Started

### Prerequisites
- Flutter SDK installed
- Dart SDK (comes with Flutter)

### Running the App
```bash
flutter run
```

### Building for Different Targets

**Android APK:**
```bash
flutter build apk
```

**iOS:**
```bash
flutter build ios
```

**Web:**
```bash
flutter build web --base-href /build/web/
```

**Windows:**
```bash
flutter build windows
```

**macOS:**
```bash
flutter build macos
```

**Linux:**
```bash
flutter build linux
```

## Web Development & Deployment

### Local Development
To test the web build locally:
1. Build: `flutter build web --base-href /build/web/`
2. Install Live Server extension in VS Code
3. Right-click `build/web/index.html` → "Open with Live Server"

### Deployment
This project includes a `vercel.json` configuration for automatic Vercel deployments on push to Git.

For manual/static hosting, the built web files are in `build/web/`:
1. Copy contents of `build/web/` to your web server or GitHub Pages
2. For GitHub Pages: commit the `build/web/` contents to a `gh-pages` branch
3. Enable GitHub Pages in repository settings

## Project Structure
- `lib/main.dart` - App entry point
- `lib/gradient_container.dart` - Reusable gradient background container
- `lib/dice_roller.dart` - Main dice rolling widget
- `assets/images/` - Dice image assets
- `vercel.json` - Vercel build & deployment configuration
- `build/web/` - Web build output (after `flutter build web`)

## Web demo

[Click here to Preview on Vercel](https://flutterdiceroller.vercel.app/)
