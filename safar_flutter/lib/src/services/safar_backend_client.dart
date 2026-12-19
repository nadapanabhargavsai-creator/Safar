import 'dart:async';

import 'package:safar_client/safar_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

import '../config/app_config.dart';
import '../logging/safar_logger.dart';

/// User-facing exception thrown when a SAFAR backend request fails.
class SafarApiException implements Exception {
  final String message;
  final Object? cause;

  const SafarApiException(this.message, {this.cause});

  @override
  String toString() => message;
}

/// Abstract backend gateway so UI widgets can be tested with fakes or live Serverpod.
abstract class SafarBackendGateway {
  AppConfig get config;

  Future<BackendHealth> checkHealth();

  Future<Greeting> sayHello(String name);
}

/// Production Serverpod client wrapper with timeouts, logging, and error normalization.
class SafarBackendClient implements SafarBackendGateway {
  @override
  final AppConfig config;

  final Client client;

  SafarBackendClient._({
    required this.config,
    required this.client,
  });

  /// Creates and configures a [SafarBackendClient] from [config].
  factory SafarBackendClient.fromConfig(AppConfig config) {
    final client = Client(
      config.serverUrl,
      connectionTimeout: config.requestTimeout,
      onSucceededCall: (context) {
        SafarLogger.info(
          'RPC succeeded: ${context.endpointName}.${context.methodName}',
        );
      },
      onFailedCall: (context, error, stackTrace) {
        SafarLogger.error(
          'RPC failed: ${context.endpointName}.${context.methodName}',
          error: error,
          stackTrace: stackTrace,
        );
      },
    )..connectivityMonitor = FlutterConnectivityMonitor();

    SafarLogger.info(
      'Initialized Serverpod client (env=${config.environment.name}, url=${config.serverUrl}).',
    );

    return SafarBackendClient._(config: config, client: client);
  }

  @override
  Future<BackendHealth> checkHealth() async {
    return _execute(
      operation: 'health.check',
      call: () => client.health.check(),
    );
  }

  @override
  Future<Greeting> sayHello(String name) async {
    return _execute(
      operation: 'greeting.hello',
      call: () => client.greeting.hello(name),
    );
  }

  Future<T> _execute<T>({
    required String operation,
    required Future<T> Function() call,
  }) async {
    try {
      return await call().timeout(config.requestTimeout);
    } on TimeoutException catch (error, stackTrace) {
      SafarLogger.warning('Request timed out for $operation', error);
      Error.throwWithStackTrace(
        SafarApiException(
          'Backend request timed out after ${config.requestTimeout.inSeconds}s. '
          'Verify Serverpod is running at ${config.serverUrl}.',
          cause: error,
        ),
        stackTrace,
      );
    } on ServerpodClientHttpException catch (error, stackTrace) {
      SafarLogger.error(
        'Serverpod HTTP error in $operation (status=${error.statusCode})',
        error: error,
        stackTrace: stackTrace,
      );
      Error.throwWithStackTrace(
        SafarApiException(
          'Server returned status ${error.statusCode}: ${error.message}',
          cause: error,
        ),
        stackTrace,
      );
    } on ServerpodClientException catch (error, stackTrace) {
      SafarLogger.error(
        'Serverpod client error in $operation',
        error: error,
        stackTrace: stackTrace,
      );
      Error.throwWithStackTrace(
        SafarApiException(
          'Unable to reach SAFAR backend at ${config.serverUrl}: ${error.message}',
          cause: error,
        ),
        stackTrace,
      );
    } catch (error, stackTrace) {
      SafarLogger.error(
        'Unexpected error in $operation',
        error: error,
        stackTrace: stackTrace,
      );
      Error.throwWithStackTrace(
        SafarApiException(
          'Unable to reach SAFAR backend at ${config.serverUrl}. '
          'Ensure the Serverpod server is running locally.',
          cause: error,
        ),
        stackTrace,
      );
    }
  }
}
