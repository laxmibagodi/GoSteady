import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' hide UserProfile;

import '../generated/protocol.dart';

/// Server-side authentication and RBAC guard used by every protected endpoint.
///
/// Never trusts client-supplied user IDs or roles. Always resolves the caller
/// from `session.authenticated?.authUserId` and authoritative DB records.
class AuthGuard {
  const AuthGuard._();

  /// Returns the authenticated caller's [UuidValue] or throws [RideSureException].
  static UuidValue requireAuthUserId(Session session) {
    final auth = session.authenticated;
    if (auth == null) {
      throw RideSureException(
        code: 'UNAUTHENTICATED',
        message: 'Please sign in to perform this action.',
      );
    }
    return auth.authUserId;
  }

  /// Resolves the caller's [UserProfile] from PostgreSQL, or throws.
  static Future<UserProfile> requireProfile(Session session) async {
    final authUserId = requireAuthUserId(session);
    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (profile == null) {
      throw RideSureException(
        code: 'PROFILE_NOT_FOUND',
        message: 'Please complete your GoSteady profile first.',
      );
    }
    if (profile.accountStatus == 'suspended') {
      throw RideSureException(
        code: 'ACCOUNT_SUSPENDED',
        message:
            profile.suspensionReason ??
            'Your account has been suspended by an administrator.',
      );
    }
    return profile;
  }

  /// Requires the caller to hold one of [allowedRoles].
  static Future<UserProfile> requireRole(
    Session session,
    Set<UserRole> allowedRoles,
  ) async {
    final profile = await requireProfile(session);
    if (!allowedRoles.contains(profile.role)) {
      throw RideSureException(
        code: 'FORBIDDEN',
        message: 'You do not have permission for this action.',
      );
    }
    return profile;
  }

  /// Requires admin access via either DB [UserRole.admin] or Serverpod [Scope.admin].
  static Future<UserProfile> requireAdmin(Session session) async {
    final profile = await requireProfile(session);
    final hasScope =
        session.authenticated?.scopes.contains(Scope.admin) ?? false;
    if (profile.role != UserRole.admin && !hasScope) {
      throw RideSureException(
        code: 'ADMIN_REQUIRED',
        message: 'Administrator access is required for this resource.',
      );
    }
    return profile;
  }

  /// Verifies that the caller owns the resource or is an administrator.
  static void ensureOwnerOrAdmin(UserProfile caller, int ownerUserId) {
    if (caller.id != ownerUserId && caller.role != UserRole.admin) {
      throw RideSureException(
        code: 'FORBIDDEN',
        message: 'You can only manage your own records.',
      );
    }
  }
}
