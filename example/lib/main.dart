import 'package:flutter/material.dart';
import 'package:flowconfig_flutter/flowconfig.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    await FlowConfig.initialize(
      sdkKey: 'test_key',
      debugMode: true,
    );
  } catch (e) {
    print('Failed to initialize FlowConfig: $e');
  }

  // 1. Maintenance Check before runApp
  if (FlowConfig.shouldShowMaintenance('1.0.0')) {
    runApp(const MaintenanceApp());
    return;
  }

  // 2. Version Check
  final status = FlowConfig.checkVersion('1.0.0');
  if (status == VersionStatus.updateRequired) {
    runApp(const ForceUpdateApp());
    return;
  }

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    // 7. Background sync listener
    FlowConfig.onConfigUpdated.listen((_) {
      if (mounted) setState(() {});
    });

    // Show announcement if exists
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (FlowConfig.hasAnnouncement) {
        final a = FlowConfig.currentAnnouncement!;
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: Text(a.title),
            content: Text(a.description),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(a.buttonText ?? 'Close'),
              )
            ],
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Check maintenance dynamically
    if (FlowConfig.shouldShowMaintenance('1.0.0')) {
      return const MaintenanceApp();
    }

    // Check version dynamically
    final status = FlowConfig.checkVersion('1.0.0');
    if (status == VersionStatus.updateRequired) {
      return const ForceUpdateApp();
    }

    // 4. Config values usage
    final primaryColor = FlowConfig.getColor('primary_color', defaultValue: Colors.blue);
    final appTitle = FlowConfig.getString('app_title', defaultValue: 'FlowConfig Example');

    // 5. Feature flags usage
    final showNewFeature = FlowConfig.isEnabled('new_feature');

    return MaterialApp(
      title: appTitle,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: Text(appTitle),
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Welcome to $appTitle!'),
              const SizedBox(height: 20),
              if (showNewFeature)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text('🚀 New Feature Enabled!'),
                  ),
                ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // 8. Custom analytics tracking
                  FlowConfig.track('button_clicked', data: {'button': 'test'});
                },
                child: const Text('Track Event'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MaintenanceApp extends StatelessWidget {
  const MaintenanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    final status = FlowConfig.maintenanceStatus;
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.build, size: 64),
              const SizedBox(height: 16),
              Text(status.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(status.message),
            ],
          ),
        ),
      ),
    );
  }
}

class ForceUpdateApp extends StatelessWidget {
  const ForceUpdateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.update, size: 64),
              const SizedBox(height: 16),
              const Text('Update Required', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(FlowConfig.customMessage ?? 'Please update to continue using the app.'),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  final url = FlowConfig.playStoreUrl ?? FlowConfig.appStoreUrl ?? 'https://store.example.com';
                  print('Opening Store URL: $url');
                  // In a real app, use url_launcher to open this URL
                },
                child: const Text('Update Now'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
