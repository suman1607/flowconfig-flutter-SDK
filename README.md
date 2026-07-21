# FlowConfig Flutter SDK

[![pub.dev](https://img.shields.io/pub/v/flowconfig_flutter)](https://pub.dev/packages/flowconfig_flutter)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

**FlowConfig** is the ultimate Remote Configuration SDK built for solo developers, indie hackers, and agile teams. It allows you to control your app's behavior, UI, and features in real-time, **without ever waiting for App Store or Play Store approval.**

Imagine launching a new feature behind a toggle, instantly forcing users to update to a bug-free version, or putting your app into maintenance mode with the click of a button. FlowConfig makes this effortless.

---

## 🚀 Why Use FlowConfig?

If you are a solo developer, you know the pain of submitting an app update just to fix a typo, change a color, or hide a broken feature. FlowConfig solves this by letting you:

- **Move Fast:** Change text, colors, and layout configurations instantly from the cloud.
- **Rollout Safely:** Use Feature Flags to hide new features until they are ready, or release them slowly to a percentage of users.
- **Lock Down Old Versions:** Did you push a critical bug in version `1.0.0`? Instantly trigger a **Force Update** screen blocking everyone below version `1.0.1`.
- **Communicate:** Push in-app popups and announcements to your users instantly (e.g., "Special Weekend Sale!").
- **Offline First:** Configs are cached locally. Your app will load them instantly in under 100ms, even with no internet connection.

---

## 📦 Installation

Add this to your `pubspec.yaml`:
\`\`\`yaml
dependencies:
  flowconfig_flutter: ^1.0.0
\`\`\`

---

## ⚡ Quick Start

Initialize the SDK exactly once, right inside your `main.dart` before `runApp`.

\`\`\`dart
import 'package:flowconfig_flutter/flowconfig.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize with your SDK Key
  await FlowConfig.initialize(
    sdkKey: 'fc_prod_YOUR_KEY', 
    debugMode: true, // Set to true to see logs in development
  );

  runApp(const MyApp());
}
\`\`\`

*(Note: You can get your SDK key from your self-hosted FlowConfig Dashboard under Project -> Settings -> API Keys).*

---

## 📖 Feature Guide

### 1. Remote Configs (Dynamic UI)
You can remotely change colors, text, booleans, and even raw JSON. It uses a smart fallback system: if the user is offline or the key doesn't exist, it uses your `defaultValue`.

\`\`\`dart
// Change UI text remotely
final title = FlowConfig.getString('app_title', defaultValue: 'My Awesome App');

// Change integers or limits
final maxFreeItems = FlowConfig.getInt('max_free_items', defaultValue: 3);

// Change colors directly
final themeColor = FlowConfig.getColor('primary_color', defaultValue: Colors.blue);
\`\`\`

### 2. Feature Flags
Building a complex feature? Wrap it in a Feature Flag. In the dashboard, you can leave it off until it's ready, or turn it on for 50% of your users as an A/B test!

\`\`\`dart
if (FlowConfig.isEnabled('new_checkout_design')) {
  return NewCheckoutScreen();
} else {
  return OldCheckoutScreen();
}
\`\`\`

### 3. Force Updates
Stop supporting old, buggy versions of your app. In the dashboard, set a Minimum Version (e.g., `2.0.0`). The SDK will compare it against the version you pass in, and lock them out if they are outdated.

\`\`\`dart
void main() async {
  // ... initialize ...

  // Check version (pass your app's current version)
  final status = FlowConfig.checkVersion('1.0.0');
  
  if (status == VersionStatus.updateRequired) {
    runApp(const ForceUpdateLockScreen()); // Your custom lock screen
    return;
  }

  runApp(const MyApp());
}
\`\`\`

### 4. Maintenance Mode
Server down? Database migrating? Flip the Maintenance switch in the dashboard.

\`\`\`dart
if (FlowConfig.shouldShowMaintenance('1.0.0')) {
  runApp(const MaintenanceScreen()); // Blocks the whole app
  return;
}
\`\`\`

### 5. In-App Announcements
Want to tell your users about a new feature or a sale? Set up an announcement in the dashboard. The SDK gives you the exact text, title, and button link!

\`\`\`dart
if (FlowConfig.hasAnnouncement) {
  final a = FlowConfig.currentAnnouncement!;
  
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text(a.title),
      content: Text(a.description),
      actions: [
        TextButton(
          onPressed: () {
             // Example: launchUrl(a.buttonActionValue);
          },
          child: Text(a.buttonText ?? 'Check it out'),
        )
      ],
    ),
  );
}
\`\`\`

---

## 🔄 Listening to Real-Time Updates
Configs cache automatically on startup. But if you want your UI to magically update the *moment* they refresh or bring the app from the background, just listen to the stream!

\`\`\`dart
@override
void initState() {
  super.initState();
  
  // Rebuild the UI whenever configs refresh!
  FlowConfig.onConfigUpdated.listen((_) {
    if (mounted) setState(() {});
  });
}
\`\`\`

You can manually trigger a background fetch (for example, on a Pull-to-Refresh):
\`\`\`dart
await FlowConfig.refresh();
\`\`\`

---

## 🤝 Open Source
This SDK connects directly to the self-hosted FlowConfig Dashboard. It is open-source and built for the community. Feel free to open issues, submit Pull Requests, and help us make app configuration effortless for solo developers everywhere!
