import 'dart:async';

import 'package:safar_client/safar_client.dart';

import 'src/config/app_config.dart';
import 'src/services/safar_backend_client.dart';

late final AppConfig appConfig;
late final SafarBackendClient backendClient;

/// Backward-compatible access to the underlying Serverpod generated [Client].
Client get client => backendClient.client;

/// Initializes environment configuration and the Serverpod [Client].
Future<void> initializeClient() async {
  appConfig = await AppConfig.load();
  backendClient = SafarBackendClient.fromConfig(appConfig);
}
