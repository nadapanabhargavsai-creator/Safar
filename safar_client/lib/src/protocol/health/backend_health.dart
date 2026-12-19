/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Health and readiness status returned by the SAFAR backend.
abstract class BackendHealth
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BackendHealth._({
    required this.status,
    required this.service,
    required this.environment,
    required this.databaseConnected,
    this.databaseLatencyMs,
    required this.serverTimeUtc,
    required this.version,
    required this.message,
  });

  factory BackendHealth({
    required String status,
    required String service,
    required String environment,
    required bool databaseConnected,
    int? databaseLatencyMs,
    required DateTime serverTimeUtc,
    required String version,
    required String message,
  }) = _BackendHealthImpl;

  factory BackendHealth.fromJson(Map<String, dynamic> jsonSerialization) {
    return BackendHealth(
      status: jsonSerialization['status'] as String,
      service: jsonSerialization['service'] as String,
      environment: jsonSerialization['environment'] as String,
      databaseConnected: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['databaseConnected'],
      ),
      databaseLatencyMs: jsonSerialization['databaseLatencyMs'] as int?,
      serverTimeUtc: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['serverTimeUtc'],
      ),
      version: jsonSerialization['version'] as String,
      message: jsonSerialization['message'] as String,
    );
  }

  /// Overall service status: "ok" or "degraded".
  String status;

  /// Service identifier.
  String service;

  /// Active Serverpod run mode (development, test, staging, production).
  String environment;

  /// Whether the PostgreSQL database connection succeeded.
  bool databaseConnected;

  /// Measured PostgreSQL round-trip latency in milliseconds, if connected.
  int? databaseLatencyMs;

  /// Current backend UTC timestamp.
  DateTime serverTimeUtc;

  /// Application version string.
  String version;

  /// Human-readable diagnostic message.
  String message;

  /// Returns a shallow copy of this [BackendHealth]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BackendHealth copyWith({
    String? status,
    String? service,
    String? environment,
    bool? databaseConnected,
    int? databaseLatencyMs,
    DateTime? serverTimeUtc,
    String? version,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BackendHealth',
      'status': status,
      'service': service,
      'environment': environment,
      'databaseConnected': databaseConnected,
      if (databaseLatencyMs != null) 'databaseLatencyMs': databaseLatencyMs,
      'serverTimeUtc': serverTimeUtc.toJson(),
      'version': version,
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BackendHealth',
      'status': status,
      'service': service,
      'environment': environment,
      'databaseConnected': databaseConnected,
      if (databaseLatencyMs != null) 'databaseLatencyMs': databaseLatencyMs,
      'serverTimeUtc': serverTimeUtc.toJson(),
      'version': version,
      'message': message,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BackendHealthImpl extends BackendHealth {
  _BackendHealthImpl({
    required String status,
    required String service,
    required String environment,
    required bool databaseConnected,
    int? databaseLatencyMs,
    required DateTime serverTimeUtc,
    required String version,
    required String message,
  }) : super._(
         status: status,
         service: service,
         environment: environment,
         databaseConnected: databaseConnected,
         databaseLatencyMs: databaseLatencyMs,
         serverTimeUtc: serverTimeUtc,
         version: version,
         message: message,
       );

  /// Returns a shallow copy of this [BackendHealth]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BackendHealth copyWith({
    String? status,
    String? service,
    String? environment,
    bool? databaseConnected,
    Object? databaseLatencyMs = _Undefined,
    DateTime? serverTimeUtc,
    String? version,
    String? message,
  }) {
    return BackendHealth(
      status: status ?? this.status,
      service: service ?? this.service,
      environment: environment ?? this.environment,
      databaseConnected: databaseConnected ?? this.databaseConnected,
      databaseLatencyMs: databaseLatencyMs is int?
          ? databaseLatencyMs
          : this.databaseLatencyMs,
      serverTimeUtc: serverTimeUtc ?? this.serverTimeUtc,
      version: version ?? this.version,
      message: message ?? this.message,
    );
  }
}
