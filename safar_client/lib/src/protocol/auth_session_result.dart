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
import 'package:safar_client/src/protocol/protocol.dart' as _inckh3k2;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'user.dart' as _iv73i78m;

/// Authentication response containing the student profile and bearer token.
abstract class AuthSessionResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AuthSessionResult._({
    required this.user,
    required this.token,
    required this.expiresAt,
  });

  factory AuthSessionResult({
    required _iv73i78m.User user,
    required String token,
    required DateTime expiresAt,
  }) = _AuthSessionResultImpl;

  factory AuthSessionResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuthSessionResult(
      user: _inckh3k2.Protocol().deserialize<_iv73i78m.User>(
        jsonSerialization['user'],
      ),
      token: jsonSerialization['token'] as String,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  _iv73i78m.User user;

  String token;

  DateTime expiresAt;

  /// Returns a shallow copy of this [AuthSessionResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AuthSessionResult copyWith({
    _iv73i78m.User? user,
    String? token,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuthSessionResult',
      'user': user.toJson(),
      'token': token,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuthSessionResult',
      'user': user.toJsonForProtocol(),
      'token': token,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AuthSessionResultImpl extends AuthSessionResult {
  _AuthSessionResultImpl({
    required _iv73i78m.User user,
    required String token,
    required DateTime expiresAt,
  }) : super._(
         user: user,
         token: token,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [AuthSessionResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AuthSessionResult copyWith({
    _iv73i78m.User? user,
    String? token,
    DateTime? expiresAt,
  }) {
    return AuthSessionResult(
      user: user ?? this.user.copyWith(),
      token: token ?? this.token,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}
