import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Handles password hashing, session tokens, authentication, and ownership checks.
class SafarAuthService {
  const SafarAuthService._();

  static final Random _secureRandom = Random.secure();
  static const Duration sessionDuration = Duration(days: 7);

  /// Generates a 16-byte random hex salt.
  static String generateSalt() {
    final bytes = List<int>.generate(16, (_) => _secureRandom.nextInt(256));
    return _toHex(bytes);
  }

  /// Generates a 32-byte random bearer token (hex).
  static String generateRawToken() {
    final bytes = List<int>.generate(32, (_) => _secureRandom.nextInt(256));
    return _toHex(bytes);
  }

  /// Computes SHA-256 hex digest for storing session tokens safely in PostgreSQL.
  static String hashToken(String rawToken) {
    final normalized = stripBearerPrefix(rawToken);
    return sha256.convert(utf8.encode(normalized)).toString();
  }

  /// Computes an iterated HMAC-SHA256 password hash using [salt].
  static String hashPassword(String password, String salt) {
    final key = utf8.encode(salt);
    List<int> digest = utf8.encode('$salt:$password');
    final hmac = Hmac(sha256, key);
    for (var i = 0; i < 10000; i++) {
      digest = hmac.convert(digest).bytes;
    }
    return _toHex(digest);
  }

  /// Constant-time verification of [password] against [expectedHash].
  static bool verifyPassword(String password, String salt, String expectedHash) {
    final actual = hashPassword(password, salt);
    if (actual.length != expectedHash.length) return false;
    var diff = 0;
    for (var i = 0; i < actual.length; i++) {
      diff |= actual.codeUnitAt(i) ^ expectedHash.codeUnitAt(i);
    }
    return diff == 0;
  }

  static String stripBearerPrefix(String token) {
    final trimmed = token.trim();
    if (trimmed.toLowerCase().startsWith('bearer ')) {
      return trimmed.substring(7).trim();
    }
    return trimmed;
  }

  /// Serverpod [AuthenticationHandler] resolving bearer tokens to [AuthenticationInfo].
  static Future<AuthenticationInfo?> authenticate(
    Session session,
    String token,
  ) async {
    final cleaned = stripBearerPrefix(token);
    if (cleaned.isEmpty) return null;

    final tokenHash = hashToken(cleaned);
    final userSession = await UserSession.db.findFirstRow(
      session,
      where: (t) => t.tokenHash.equals(tokenHash),
    );
    if (userSession == null) return null;

    if (userSession.expiresAt.isBefore(DateTime.now().toUtc())) {
      await UserSession.db.deleteRow(session, userSession);
      return null;
    }

    return AuthenticationInfo(
      '${userSession.userId}',
      <Scope>{},
      authId: '${userSession.id ?? userSession.userId}',
    );
  }

  /// Creates and stores a new [UserSession], returning the raw token and expiry.
  static Future<({String token, DateTime expiresAt})> createSession(
    Session session,
    int userId,
  ) async {
    final rawToken = generateRawToken();
    final tokenHash = hashToken(rawToken);
    final now = DateTime.now().toUtc();
    final expiresAt = now.add(sessionDuration);

    await UserSession.db.insertRow(
      session,
      UserSession(
        userId: userId,
        tokenHash: tokenHash,
        expiresAt: expiresAt,
        createdAt: now,
      ),
    );

    return (token: rawToken, expiresAt: expiresAt);
  }

  /// Returns the authenticated user's ID or throws [SafarException] (`UNAUTHORIZED`).
  static int requireUserId(Session session) {
    final auth = session.authenticated;
    if (auth == null) {
      throw SafarException(
        code: 'UNAUTHORIZED',
        message: 'Authentication required to perform this action.',
      );
    }
    final userId = int.tryParse(auth.userIdentifier);
    if (userId == null || userId <= 0) {
      throw SafarException(
        code: 'UNAUTHORIZED',
        message: 'Invalid authenticated user identifier.',
      );
    }
    return userId;
  }

  /// Ensures the caller owns [ownerId], otherwise throws [SafarException] (`FORBIDDEN`).
  static int requireOwnership(
    Session session,
    int ownerId,
    String resourceName,
  ) {
    final callerId = requireUserId(session);
    if (callerId != ownerId) {
      throw SafarException(
        code: 'FORBIDDEN',
        message: 'You do not have permission to access or modify this $resourceName.',
      );
    }
    return callerId;
  }

  static String _toHex(List<int> bytes) {
    final buffer = StringBuffer();
    for (final b in bytes) {
      buffer.write(b.toRadixString(16).padLeft(2, '0'));
    }
    return buffer.toString();
  }
}
