import 'dart:ui';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'src/logging/safar_logger.dart';
import 'src/screens/splash_screen.dart';
import 'src/services/location_service.dart';
import 'src/services/safar_backend_client.dart';
import 'src/state/safar_app_state.dart';
import 'src/theme/safar_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterError.onError = (details) {
    SafarLogger.error(
      'Unhandled Flutter framework error',
      error: details.exception,
      stackTrace: details.stack,
    );
    FlutterError.presentError(details);
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    SafarLogger.error(
      'Unhandled platform error',
      error: error,
      stackTrace: stack,
    );
    return false;
  };

  await initializeClient();
  runApp(SafarApp(backend: backendClient));
}

/// Root widget for the SAFAR carpooling application.
class SafarApp extends StatefulWidget {
  final SafarBackendGateway backend;
  final SafarLocationGateway locationGateway;
  final Duration splashDuration;
  final bool initiallyAuthenticated;

  const SafarApp({
    super.key,
    required this.backend,
    this.locationGateway = const SafarLocationService(),
    this.splashDuration = const Duration(milliseconds: 1700),
    this.initiallyAuthenticated = false,
  });

  @override
  State<SafarApp> createState() => _SafarAppState();
}

class _SafarAppState extends State<SafarApp> {
  late final SafarAppState _appState;

  @override
  void initState() {
    super.initState();
    _appState = SafarAppState(
      backend: widget.backend,
      locationGateway: widget.locationGateway,
      initiallyAuthenticated: widget.initiallyAuthenticated,
    );
  }

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isTest =
        WidgetsBinding.instance.runtimeType.toString().contains('Test');
    final theme = SafarTheme.dark(useGoogleFonts: !isTest);

    return MaterialApp(
      title: 'Safar. — One Platform. Endless Connections.',
      debugShowCheckedModeBanner: false,
      theme: theme,
      darkTheme: theme,
      themeMode: ThemeMode.dark,
      home: SplashScreen(
        appState: _appState,
        splashDuration: widget.splashDuration,
      ),
    );
  }
}
