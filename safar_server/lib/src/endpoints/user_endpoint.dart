import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_service.dart';
import '../services/validation_service.dart';

/// Manages student registration, authentication, and profile retrieval/updates.
class UserEndpoint extends Endpoint {
  /// Registers a new student user, stores salted password credentials, and
  /// returns an authenticated session token.
  Future<AuthSessionResult> registerUser(
    Session session,
    String name,
    String email,
    String college,
    String password, {
    String? profileImage,
  }) async {
    final cleanName = SafarValidation.requireText(name, 'Name', maxLength: 100);
    final cleanEmail = SafarValidation.validateEmail(email);
    final cleanCollege = SafarValidation.requireText(
      college,
      'College',
      maxLength: 140,
    );
    final validPassword = SafarValidation.validatePassword(password);
    final cleanImage = profileImage?.trim();

    final existing = await User.db.findFirstRow(
      session,
      where: (t) => t.email.equals(cleanEmail),
    );
    if (existing != null) {
      throw SafarException(
        code: 'CONFLICT',
        message: 'An account with this email already exists.',
      );
    }

    final salt = SafarAuthService.generateSalt();
    final passwordHash = SafarAuthService.hashPassword(validPassword, salt);
    final now = DateTime.now().toUtc();

    final result = await session.db.transaction((transaction) async {
      final user = await User.db.insertRow(
        session,
        User(
          name: cleanName,
          email: cleanEmail,
          college: cleanCollege,
          profileImage: (cleanImage == null || cleanImage.isEmpty)
              ? null
              : cleanImage,
          verificationStatus: cleanEmail.endsWith('.edu') ||
                  cleanEmail.contains('.edu.') ||
                  cleanEmail.contains('.ac.')
              ? VerificationStatus.verified
              : VerificationStatus.pending,
          rating: 5.0,
          createdAt: now,
        ),
        transaction: transaction,
      );

      await UserCredential.db.insertRow(
        session,
        UserCredential(
          userId: user.id!,
          passwordHash: passwordHash,
          salt: salt,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      return user;
    });

    final authSession = await SafarAuthService.createSession(
      session,
      result.id!,
    );
    session.log('Registered user id=${result.id} (${result.college}).');
    return AuthSessionResult(
      user: result,
      token: authSession.token,
      expiresAt: authSession.expiresAt,
    );
  }

  /// Authenticates an existing student user and issues a fresh session token.
  Future<AuthSessionResult> loginUser(
    Session session,
    String email,
    String password,
  ) async {
    final cleanEmail = SafarValidation.validateEmail(email);
    final validPassword = SafarValidation.validatePassword(password);

    final user = await User.db.findFirstRow(
      session,
      where: (t) => t.email.equals(cleanEmail),
    );
    if (user == null || user.id == null) {
      throw SafarException(
        code: 'UNAUTHORIZED',
        message: 'Invalid email or password.',
      );
    }

    final credential = await UserCredential.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(user.id!),
    );
    if (credential == null ||
        !SafarAuthService.verifyPassword(
          validPassword,
          credential.salt,
          credential.passwordHash,
        )) {
      throw SafarException(
        code: 'UNAUTHORIZED',
        message: 'Invalid email or password.',
      );
    }

    final authSession = await SafarAuthService.createSession(
      session,
      user.id!,
    );
    return AuthSessionResult(
      user: user,
      token: authSession.token,
      expiresAt: authSession.expiresAt,
    );
  }

  /// Returns the authenticated user's profile, or a public student profile by [userId].
  Future<User> getUserProfile(Session session, {int? userId}) async {
    final callerId = SafarAuthService.requireUserId(session);
    final targetId = userId ?? callerId;

    final user = await User.db.findById(session, targetId);
    if (user == null) {
      throw SafarException(
        code: 'NOT_FOUND',
        message: 'User profile not found.',
      );
    }
    return user;
  }

  /// Updates the authenticated user's own profile.
  Future<User> updateUserProfile(
    Session session, {
    String? name,
    String? college,
    String? profileImage,
  }) async {
    final callerId = SafarAuthService.requireUserId(session);
    final user = await User.db.findById(session, callerId);
    if (user == null) {
      throw SafarException(
        code: 'NOT_FOUND',
        message: 'User profile not found.',
      );
    }

    final updated = user.copyWith(
      name: name != null
          ? SafarValidation.requireText(name, 'Name', maxLength: 100)
          : user.name,
      college: college != null
          ? SafarValidation.requireText(college, 'College', maxLength: 140)
          : user.college,
      profileImage: profileImage != null
          ? (profileImage.trim().isEmpty ? null : profileImage.trim())
          : user.profileImage,
    );

    return User.db.updateRow(session, updated);
  }

  /// Revokes the caller's active session token.
  Future<bool> logoutUser(Session session) async {
    final auth = session.authenticated;
    if (auth == null) return false;
    final sessionRowId = int.tryParse(auth.authId);
    if (sessionRowId == null) return false;

    final deleted = await UserSession.db.deleteWhere(
      session,
      where: (t) => t.id.equals(sessionRowId),
    );
    return deleted.isNotEmpty;
  }
}
