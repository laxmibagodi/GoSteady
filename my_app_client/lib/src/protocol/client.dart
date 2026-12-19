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
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:my_app_client/src/protocol/core/commute_route.dart'
    as _i6k536ay;
import 'package:my_app_client/src/protocol/core/ride.dart' as _ichjgldn;
import 'package:my_app_client/src/protocol/core/ride_participant.dart'
    as _ibf7d6kj;
import 'package:my_app_client/src/protocol/core/system_config.dart'
    as _ih84yjxl;
import 'package:my_app_client/src/protocol/core/user_profile.dart' as _iv4zf48g;
import 'package:my_app_client/src/protocol/core/vehicle.dart' as _i4ga3i59;
import 'package:my_app_client/src/protocol/dto/admin_analytics_snapshot.dart'
    as _ilp1yxlb;
import 'package:my_app_client/src/protocol/dto/backup_group_detail.dart'
    as _imfl3121;
import 'package:my_app_client/src/protocol/dto/calculated_route.dart'
    as _i71dxgvj;
import 'package:my_app_client/src/protocol/dto/commute_dashboard_snapshot.dart'
    as _iqydbmjh;
import 'package:my_app_client/src/protocol/dto/driver_dashboard_summary.dart'
    as _ihsueavx;
import 'package:my_app_client/src/protocol/dto/driver_performance_summary.dart'
    as _iaqgy6kn;
import 'package:my_app_client/src/protocol/dto/driver_simulation_state.dart'
    as _iucnu045;
import 'package:my_app_client/src/protocol/dto/map_config_dto.dart'
    as _i7c7u79l;
import 'package:my_app_client/src/protocol/dto/place_suggestion.dart'
    as _i2ma9t6l;
import 'package:my_app_client/src/protocol/dto/realtime_event.dart'
    as _iw0merjo;
import 'package:my_app_client/src/protocol/dto/recovery_snapshot.dart'
    as _i38wmk1d;
import 'package:my_app_client/src/protocol/dto/rewards_summary.dart'
    as _ibvz1n9x;
import 'package:my_app_client/src/protocol/dto/ride_match_result.dart'
    as _ielwg7p9;
import 'package:my_app_client/src/protocol/dto/route_eta_info.dart'
    as _ig9bn7it;
import 'package:my_app_client/src/protocol/dto/sdg_impact_summary.dart'
    as _i28b4pgm;
import 'package:my_app_client/src/protocol/dto/trust_summary.dart' as _iz1y8v0k;
import 'package:my_app_client/src/protocol/dto/voice_command_response.dart'
    as _ij96yqhc;
import 'package:my_app_client/src/protocol/enums/check_in_type.dart'
    as _ij3s4plm;
import 'package:my_app_client/src/protocol/enums/commuter_type.dart'
    as _i8l0wd8t;
import 'package:my_app_client/src/protocol/enums/dispute_category.dart'
    as _i6l0pfhw;
import 'package:my_app_client/src/protocol/enums/disruption_type.dart'
    as _iwrm769v;
import 'package:my_app_client/src/protocol/greetings/greeting.dart'
    as _i7zoypt3;
import 'package:my_app_client/src/protocol/recovery/backup_ride_recommendation.dart'
    as _i8n8ejq6;
import 'package:my_app_client/src/protocol/recovery/commute_backup_group.dart'
    as _irql5sxo;
import 'package:my_app_client/src/protocol/recovery/ride_check_in.dart'
    as _ietj0pl4;
import 'package:my_app_client/src/protocol/recovery/ride_event.dart'
    as _ioqmkobz;
import 'package:my_app_client/src/protocol/trust/app_notification.dart'
    as _id5x0ms6;
import 'package:my_app_client/src/protocol/trust/dispute_audit_event.dart'
    as _idub65m3;
import 'package:my_app_client/src/protocol/trust/no_show_prediction.dart'
    as _i2ibgn7n;
import 'package:my_app_client/src/protocol/trust/prediction_record.dart'
    as _iezvbrzc;
import 'package:my_app_client/src/protocol/trust/reliability_point_ledger.dart'
    as _il00ybk4;
import 'package:my_app_client/src/protocol/trust/ride_dispute.dart'
    as _i6sal1n5;
import 'package:my_app_client/src/protocol/trust/voice_interaction.dart'
    as _ilij71q5;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Protected Admin Dashboard & Reliability Oversight endpoint.
/// All analytics are computed directly from PostgreSQL records.
/// {@category Endpoint}
class EndpointAdmin extends _isc.EndpointRef {
  EndpointAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'admin';

  _ida.Future<_ilp1yxlb.AdminAnalyticsSnapshot> getDashboard() =>
      caller.callServerEndpoint<_ilp1yxlb.AdminAnalyticsSnapshot>(
        'admin',
        'getDashboard',
        {},
      );

  _ida.Future<List<_iv4zf48g.UserProfile>> listUsers() =>
      caller.callServerEndpoint<List<_iv4zf48g.UserProfile>>(
        'admin',
        'listUsers',
        {},
      );

  _ida.Future<List<_i6sal1n5.RideDispute>> listAllDisputes() =>
      caller.callServerEndpoint<List<_i6sal1n5.RideDispute>>(
        'admin',
        'listAllDisputes',
        {},
      );

  _ida.Future<List<_ichjgldn.Ride>> listAllRides() =>
      caller.callServerEndpoint<List<_ichjgldn.Ride>>(
        'admin',
        'listAllRides',
        {},
      );

  _ida.Future<_iv4zf48g.UserProfile> verifyDriver({
    required int userId,
    required bool verified,
  }) => caller.callServerEndpoint<_iv4zf48g.UserProfile>(
    'admin',
    'verifyDriver',
    {
      'userId': userId,
      'verified': verified,
    },
  );

  _ida.Future<_iv4zf48g.UserProfile> setUserStatus({
    required int userId,
    required String status,
    String? reason,
  }) => caller.callServerEndpoint<_iv4zf48g.UserProfile>(
    'admin',
    'setUserStatus',
    {
      'userId': userId,
      'status': status,
      'reason': reason,
    },
  );

  _ida.Future<_ih84yjxl.SystemConfig> getSystemConfig() =>
      caller.callServerEndpoint<_ih84yjxl.SystemConfig>(
        'admin',
        'getSystemConfig',
        {},
      );

  _ida.Future<_ih84yjxl.SystemConfig> updateSystemConfig({
    required int cancellationGraceMinutes,
    required double maxDetourKm,
    required int recoveryWindowMinutes,
    required String routingProviderMode,
    required bool autoRescueFallback,
  }) => caller.callServerEndpoint<_ih84yjxl.SystemConfig>(
    'admin',
    'updateSystemConfig',
    {
      'cancellationGraceMinutes': cancellationGraceMinutes,
      'maxDetourKm': maxDetourKm,
      'recoveryWindowMinutes': recoveryWindowMinutes,
      'routingProviderMode': routingProviderMode,
      'autoRescueFallback': autoRescueFallback,
    },
  );

  /// Truthful integration status checks for Admin System Integrations page.
  _ida.Future<Map<String, String>> getIntegrationStatuses() =>
      caller.callServerEndpoint<Map<String, String>>(
        'admin',
        'getIntegrationStatuses',
        {},
      );

  /// Returns recent operational audit events from PostgreSQL.
  _ida.Future<List<_ioqmkobz.RideEvent>> listRecentAuditEvents() =>
      caller.callServerEndpoint<List<_ioqmkobz.RideEvent>>(
        'admin',
        'listRecentAuditEvents',
        {},
      );

  /// Real ML model monitoring & prediction vs outcome analytics for Admin.
  _ida.Future<Map<String, String>> getMlOverview() =>
      caller.callServerEndpoint<Map<String, String>>(
        'admin',
        'getMlOverview',
        {},
      );
}

/// SDG 11 Sustainable Mobility Analytics endpoint (Targets 11.2 & 11.6).
/// {@category Endpoint}
class EndpointAnalytics extends _isc.EndpointRef {
  EndpointAnalytics(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'analytics';

  _ida.Future<_i28b4pgm.SdgImpactSummary> getSdgSummary() =>
      caller.callServerEndpoint<_i28b4pgm.SdgImpactSummary>(
        'analytics',
        'getSdgSummary',
        {},
      );

  _ida.Future<double> getMyCarbonAvoidedKg() =>
      caller.callServerEndpoint<double>(
        'analytics',
        'getMyCarbonAvoidedKg',
        {},
      );
}

/// Development/Hackathon Demo endpoint for deterministic seeding and executing
/// the Zero-Stranding cancellation and breakdown demonstrations.
/// {@category Endpoint}
class EndpointDemo extends _isc.EndpointRef {
  EndpointDemo(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'demo';

  /// Idempotently loads demo dataset (development/test modes only).
  _ida.Future<Map<String, String>> ensureSeeded() =>
      caller.callServerEndpoint<Map<String, String>>(
        'demo',
        'ensureSeeded',
        {},
      );

  /// Triggers the flagship 3-passenger cancellation recovery scenario.
  _ida.Future<_i38wmk1d.RecoverySnapshot> runCancellationDemo({
    required bool emergencyBreakdown,
  }) => caller.callServerEndpoint<_i38wmk1d.RecoverySnapshot>(
    'demo',
    'runCancellationDemo',
    {'emergencyBreakdown': emergencyBreakdown},
  );
}

/// Dispute submission, evidence metadata, appeal, and admin resolution (M8).
/// {@category Endpoint}
class EndpointDispute extends _isc.EndpointRef {
  EndpointDispute(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'dispute';

  _ida.Future<_i6sal1n5.RideDispute> fileDispute({
    required int rideId,
    required _i6l0pfhw.DisputeCategory category,
    required String description,
    int? againstUserId,
    String? evidenceSummary,
  }) => caller.callServerEndpoint<_i6sal1n5.RideDispute>(
    'dispute',
    'fileDispute',
    {
      'rideId': rideId,
      'category': category,
      'description': description,
      'againstUserId': againstUserId,
      'evidenceSummary': evidenceSummary,
    },
  );

  _ida.Future<List<_i6sal1n5.RideDispute>> myDisputes() =>
      caller.callServerEndpoint<List<_i6sal1n5.RideDispute>>(
        'dispute',
        'myDisputes',
        {},
      );

  _ida.Future<_i6sal1n5.RideDispute> appealDispute({
    required int disputeId,
    required String appealNote,
  }) => caller.callServerEndpoint<_i6sal1n5.RideDispute>(
    'dispute',
    'appealDispute',
    {
      'disputeId': disputeId,
      'appealNote': appealNote,
    },
  );

  _ida.Future<List<_idub65m3.DisputeAuditEvent>> getAuditTrail(int disputeId) =>
      caller.callServerEndpoint<List<_idub65m3.DisputeAuditEvent>>(
        'dispute',
        'getAuditTrail',
        {'disputeId': disputeId},
      );

  _ida.Future<_i6sal1n5.RideDispute> resolveDispute({
    required int disputeId,
    required bool upheld,
    required String resolutionNote,
    required double trustDelta,
  }) => caller.callServerEndpoint<_i6sal1n5.RideDispute>(
    'dispute',
    'resolveDispute',
    {
      'disputeId': disputeId,
      'upheld': upheld,
      'resolutionNote': resolutionNote,
      'trustDelta': trustDelta,
    },
  );
}

/// Smart ETA, Map Config, Geoapify/OSRM Routing & Geocoding endpoint (M4).
/// {@category Endpoint}
class EndpointEta extends _isc.EndpointRef {
  EndpointEta(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'eta';

  /// Returns active tile URL template & required attribution for `flutter_map`.
  _ida.Future<_i7c7u79l.MapConfigDto> getMapConfig() =>
      caller.callServerEndpoint<_i7c7u79l.MapConfigDto>(
        'eta',
        'getMapConfig',
        {},
      );

  /// Calculates road polyline, distance, and duration via Geoapify → OSRM → Mock.
  _ida.Future<_i71dxgvj.CalculatedRoute> calculateRoute({
    required double originLat,
    required double originLng,
    required double destinationLat,
    required double destinationLng,
  }) => caller.callServerEndpoint<_i71dxgvj.CalculatedRoute>(
    'eta',
    'calculateRoute',
    {
      'originLat': originLat,
      'originLng': originLng,
      'destinationLat': destinationLat,
      'destinationLng': destinationLng,
    },
  );

  /// Searches addresses via Geoapify Autocomplete → throttled Nominatim fallback.
  _ida.Future<List<_i2ma9t6l.PlaceSuggestion>> searchPlaces(String query) =>
      caller.callServerEndpoint<List<_i2ma9t6l.PlaceSuggestion>>(
        'eta',
        'searchPlaces',
        {'query': query},
      );

  _ida.Future<_ig9bn7it.RouteEtaInfo> getRideEta(int rideId) =>
      caller.callServerEndpoint<_ig9bn7it.RouteEtaInfo>(
        'eta',
        'getRideEta',
        {'rideId': rideId},
      );

  _ida.Future<_ichjgldn.Ride> updateDriverLocation({
    required int rideId,
    required double lat,
    required double lng,
  }) => caller.callServerEndpoint<_ichjgldn.Ride>(
    'eta',
    'updateDriverLocation',
    {
      'rideId': rideId,
      'lat': lat,
      'lng': lng,
    },
  );

  _ida.Future<_ig9bn7it.RouteEtaInfo> reportDelay({
    required int rideId,
    required int delayMinutes,
    String? reason,
  }) => caller.callServerEndpoint<_ig9bn7it.RouteEtaInfo>(
    'eta',
    'reportDelay',
    {
      'rideId': rideId,
      'delayMinutes': delayMinutes,
      'reason': reason,
    },
  );

  _ida.Future<_iucnu045.DriverSimulationState> startLocationSimulation(
    int rideId,
  ) => caller.callServerEndpoint<_iucnu045.DriverSimulationState>(
    'eta',
    'startLocationSimulation',
    {'rideId': rideId},
  );

  _ida.Future<_iucnu045.DriverSimulationState?> advanceLocationSimulation(
    int rideId, {
    required int stepIncrement,
  }) => caller.callServerEndpoint<_iucnu045.DriverSimulationState?>(
    'eta',
    'advanceLocationSimulation',
    {
      'rideId': rideId,
      'stepIncrement': stepIncrement,
    },
  );

  _ida.Future<void> stopLocationSimulation(int rideId) =>
      caller.callServerEndpoint<void>(
        'eta',
        'stopLocationSimulation',
        {'rideId': rideId},
      );
}

/// In-app notifications and authenticated real-time event streaming endpoint.
/// {@category Endpoint}
class EndpointNotification extends _isc.EndpointRef {
  EndpointNotification(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'notification';

  _ida.Future<List<_id5x0ms6.AppNotification>> listMyNotifications({
    required int limit,
  }) => caller.callServerEndpoint<List<_id5x0ms6.AppNotification>>(
    'notification',
    'listMyNotifications',
    {'limit': limit},
  );

  _ida.Future<void> markAsRead(int notificationId) =>
      caller.callServerEndpoint<void>(
        'notification',
        'markAsRead',
        {'notificationId': notificationId},
      );

  _ida.Future<void> markAllAsRead() => caller.callServerEndpoint<void>(
    'notification',
    'markAllAsRead',
    {},
  );

  /// Authenticated real-time stream scoped strictly to the signed-in user
  /// (plus admin operational events when the caller holds admin role).
  _ida.Stream<_iw0merjo.RealtimeEvent> events() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iw0merjo.RealtimeEvent>,
        _iw0merjo.RealtimeEvent
      >(
        'notification',
        'events',
        {},
        {},
      );

  /// Authenticated stream for a specific ride's live status, check-in, and ETA updates.
  _ida.Stream<_iw0merjo.RealtimeEvent> rideEvents(int rideId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iw0merjo.RealtimeEvent>,
        _iw0merjo.RealtimeEvent
      >(
        'notification',
        'rideEvents',
        {'rideId': rideId},
        {},
      );
}

/// Flagship Zero-Stranding Recovery (M2) & Emergency SOS (M7) endpoint.
/// {@category Endpoint}
class EndpointRecovery extends _isc.EndpointRef {
  EndpointRecovery(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'recovery';

  _ida.Future<List<_i38wmk1d.RecoverySnapshot>> listActiveRecoveries() =>
      caller.callServerEndpoint<List<_i38wmk1d.RecoverySnapshot>>(
        'recovery',
        'listActiveRecoveries',
        {},
      );

  _ida.Future<_i38wmk1d.RecoverySnapshot> getRecoverySnapshot(
    int recoveryRequestId,
  ) => caller.callServerEndpoint<_i38wmk1d.RecoverySnapshot>(
    'recovery',
    'getRecoverySnapshot',
    {'recoveryRequestId': recoveryRequestId},
  );

  _ida.Future<List<_i8n8ejq6.BackupRideRecommendation>>
  myPendingRecommendations() =>
      caller.callServerEndpoint<List<_i8n8ejq6.BackupRideRecommendation>>(
        'recovery',
        'myPendingRecommendations',
        {},
      );

  _ida.Future<_i38wmk1d.RecoverySnapshot> respondToRecommendation({
    required int recommendationId,
    required bool accept,
  }) => caller.callServerEndpoint<_i38wmk1d.RecoverySnapshot>(
    'recovery',
    'respondToRecommendation',
    {
      'recommendationId': recommendationId,
      'accept': accept,
    },
  );

  _ida.Future<_i38wmk1d.RecoverySnapshot> reportEmergency({
    required int rideId,
    required _iwrm769v.DisruptionType disruptionType,
    required String description,
  }) => caller.callServerEndpoint<_i38wmk1d.RecoverySnapshot>(
    'recovery',
    'reportEmergency',
    {
      'rideId': rideId,
      'disruptionType': disruptionType,
      'description': description,
    },
  );
}

/// Dynamic Commute Rescue Network endpoint (M3).
/// {@category Endpoint}
class EndpointRescueNetwork extends _isc.EndpointRef {
  EndpointRescueNetwork(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'rescueNetwork';

  _ida.Future<List<_irql5sxo.CommuteBackupGroup>> listGroups({
    String? corridorCode,
    _i8l0wd8t.CommuterType? commuterType,
  }) => caller.callServerEndpoint<List<_irql5sxo.CommuteBackupGroup>>(
    'rescueNetwork',
    'listGroups',
    {
      'corridorCode': corridorCode,
      'commuterType': commuterType,
    },
  );

  _ida.Future<_imfl3121.BackupGroupDetail> getGroupDetail(int groupId) =>
      caller.callServerEndpoint<_imfl3121.BackupGroupDetail>(
        'rescueNetwork',
        'getGroupDetail',
        {'groupId': groupId},
      );

  _ida.Future<_irql5sxo.CommuteBackupGroup> createGroup({
    required String name,
    required String corridorCode,
    required _i8l0wd8t.CommuterType commuterType,
    required String originLabel,
    required String destinationLabel,
    required String departureWindow,
    required bool isPrimary,
    required bool hasBackupVehicle,
    required int backupSeatCapacity,
  }) => caller.callServerEndpoint<_irql5sxo.CommuteBackupGroup>(
    'rescueNetwork',
    'createGroup',
    {
      'name': name,
      'corridorCode': corridorCode,
      'commuterType': commuterType,
      'originLabel': originLabel,
      'destinationLabel': destinationLabel,
      'departureWindow': departureWindow,
      'isPrimary': isPrimary,
      'hasBackupVehicle': hasBackupVehicle,
      'backupSeatCapacity': backupSeatCapacity,
    },
  );

  _ida.Future<_irql5sxo.CommuteBackupGroup> joinGroup({
    required int groupId,
    required bool hasBackupVehicle,
    required int backupSeatCapacity,
  }) => caller.callServerEndpoint<_irql5sxo.CommuteBackupGroup>(
    'rescueNetwork',
    'joinGroup',
    {
      'groupId': groupId,
      'hasBackupVehicle': hasBackupVehicle,
      'backupSeatCapacity': backupSeatCapacity,
    },
  );

  _ida.Future<void> leaveGroup(int groupId) => caller.callServerEndpoint<void>(
    'rescueNetwork',
    'leaveGroup',
    {'groupId': groupId},
  );
}

/// Core Ride Lifecycle endpoint (M5): create, search, join, confirm, check-in,
/// complete, and cancel rides with strict state checks & atomic reservations.
/// {@category Endpoint}
class EndpointRide extends _isc.EndpointRef {
  EndpointRide(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ride';

  _ida.Future<List<_i6k536ay.CommuteRoute>> listRoutes() =>
      caller.callServerEndpoint<List<_i6k536ay.CommuteRoute>>(
        'ride',
        'listRoutes',
        {},
      );

  _ida.Future<_ichjgldn.Ride> createRide({
    required String title,
    required String corridorCode,
    required String originLabel,
    required double originLat,
    required double originLng,
    required String destinationLabel,
    required double destinationLat,
    required double destinationLng,
    required DateTime departureTime,
    required int totalSeats,
    int? vehicleId,
    int? routeId,
    required bool isRecurring,
    String? recurrenceDays,
    required double maxDetourKm,
  }) => caller.callServerEndpoint<_ichjgldn.Ride>(
    'ride',
    'createRide',
    {
      'title': title,
      'corridorCode': corridorCode,
      'originLabel': originLabel,
      'originLat': originLat,
      'originLng': originLng,
      'destinationLabel': destinationLabel,
      'destinationLat': destinationLat,
      'destinationLng': destinationLng,
      'departureTime': departureTime,
      'totalSeats': totalSeats,
      'vehicleId': vehicleId,
      'routeId': routeId,
      'isRecurring': isRecurring,
      'recurrenceDays': recurrenceDays,
      'maxDetourKm': maxDetourKm,
    },
  );

  _ida.Future<List<_ielwg7p9.RideMatchResult>> searchRides({
    required double pickupLat,
    required double pickupLng,
    required double dropLat,
    required double dropLng,
    DateTime? desiredDeparture,
    String? corridorCode,
    required double maxDetourKm,
  }) => caller.callServerEndpoint<List<_ielwg7p9.RideMatchResult>>(
    'ride',
    'searchRides',
    {
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'desiredDeparture': desiredDeparture,
      'corridorCode': corridorCode,
      'maxDetourKm': maxDetourKm,
    },
  );

  _ida.Future<List<_ichjgldn.Ride>> listActiveRides() =>
      caller.callServerEndpoint<List<_ichjgldn.Ride>>(
        'ride',
        'listActiveRides',
        {},
      );

  _ida.Future<List<_ichjgldn.Ride>> myDriverRides() =>
      caller.callServerEndpoint<List<_ichjgldn.Ride>>(
        'ride',
        'myDriverRides',
        {},
      );

  _ida.Future<List<_ibf7d6kj.RideParticipant>> myParticipations() =>
      caller.callServerEndpoint<List<_ibf7d6kj.RideParticipant>>(
        'ride',
        'myParticipations',
        {},
      );

  _ida.Future<List<_ibf7d6kj.RideParticipant>> getRideParticipants(
    int rideId,
  ) => caller.callServerEndpoint<List<_ibf7d6kj.RideParticipant>>(
    'ride',
    'getRideParticipants',
    {'rideId': rideId},
  );

  _ida.Future<_ibf7d6kj.RideParticipant> joinRide({
    required int rideId,
    required String pickupLabel,
    required double pickupLat,
    required double pickupLng,
    required String dropLabel,
    required double dropLat,
    required double dropLng,
    required bool autoConfirm,
  }) => caller.callServerEndpoint<_ibf7d6kj.RideParticipant>(
    'ride',
    'joinRide',
    {
      'rideId': rideId,
      'pickupLabel': pickupLabel,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'dropLabel': dropLabel,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'autoConfirm': autoConfirm,
    },
  );

  _ida.Future<_ibf7d6kj.RideParticipant> respondToRequest({
    required int participantId,
    required bool approve,
  }) => caller.callServerEndpoint<_ibf7d6kj.RideParticipant>(
    'ride',
    'respondToRequest',
    {
      'participantId': participantId,
      'approve': approve,
    },
  );

  _ida.Future<_ietj0pl4.RideCheckIn> checkIn({
    required int rideId,
    required _ij3s4plm.CheckInType checkInType,
    String? note,
    double? lat,
    double? lng,
  }) => caller.callServerEndpoint<_ietj0pl4.RideCheckIn>(
    'ride',
    'checkIn',
    {
      'rideId': rideId,
      'checkInType': checkInType,
      'note': note,
      'lat': lat,
      'lng': lng,
    },
  );

  _ida.Future<List<_ietj0pl4.RideCheckIn>> getRideCheckIns(int rideId) =>
      caller.callServerEndpoint<List<_ietj0pl4.RideCheckIn>>(
        'ride',
        'getRideCheckIns',
        {'rideId': rideId},
      );

  _ida.Future<_ichjgldn.Ride> completeRide(int rideId) =>
      caller.callServerEndpoint<_ichjgldn.Ride>(
        'ride',
        'completeRide',
        {'rideId': rideId},
      );

  _ida.Future<void> cancelMySeat(int rideId) => caller.callServerEndpoint<void>(
    'ride',
    'cancelMySeat',
    {'rideId': rideId},
  );

  /// Driver cancels a confirmed ride and immediately triggers Zero-Stranding recovery.
  _ida.Future<_i38wmk1d.RecoverySnapshot> cancelRide({
    required int rideId,
    required String reason,
  }) => caller.callServerEndpoint<_i38wmk1d.RecoverySnapshot>(
    'ride',
    'cancelRide',
    {
      'rideId': rideId,
      'reason': reason,
    },
  );
}

/// RideSure Authentication, Commuter Profile, Vehicle, and Dashboard endpoint.
///
/// Never trusts client-supplied roles: new registrations default to
/// [UserRole.passenger]. Admin access is strictly server-controlled.
/// {@category Endpoint}
class EndpointRidesureAuth extends _isc.EndpointRef {
  EndpointRidesureAuth(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ridesureAuth';

  /// Returns the current authenticated user's profile, or null if not set up.
  _ida.Future<_iv4zf48g.UserProfile?> getMyProfile() =>
      caller.callServerEndpoint<_iv4zf48g.UserProfile?>(
        'ridesureAuth',
        'getMyProfile',
        {},
      );

  /// Creates or updates the signed-in user's commuter preferences & profile.
  /// Client cannot escalate role to admin.
  _ida.Future<_iv4zf48g.UserProfile> upsertMyProfile({
    required String fullName,
    String? phone,
    required _i8l0wd8t.CommuterType commuterType,
    String? organization,
    String? homeLabel,
    double? homeLat,
    double? homeLng,
    String? destinationLabel,
    double? destinationLat,
    double? destinationLng,
    String? preferredDepartureTime,
    required double maxDetourKm,
    String? emergencyContactName,
    String? emergencyContactPhone,
    required bool notificationsEnabled,
  }) => caller.callServerEndpoint<_iv4zf48g.UserProfile>(
    'ridesureAuth',
    'upsertMyProfile',
    {
      'fullName': fullName,
      'phone': phone,
      'commuterType': commuterType,
      'organization': organization,
      'homeLabel': homeLabel,
      'homeLat': homeLat,
      'homeLng': homeLng,
      'destinationLabel': destinationLabel,
      'destinationLat': destinationLat,
      'destinationLng': destinationLng,
      'preferredDepartureTime': preferredDepartureTime,
      'maxDetourKm': maxDetourKm,
      'emergencyContactName': emergencyContactName,
      'emergencyContactPhone': emergencyContactPhone,
      'notificationsEnabled': notificationsEnabled,
    },
  );

  /// Registers a vehicle for the signed-in user (and promotes passenger -> driver).
  _ida.Future<_i4ga3i59.Vehicle> registerVehicle({
    required String make,
    required String model,
    required String color,
    required String plateNumber,
    required int seatCapacity,
    required String fuelType,
    required double co2GramsPerKm,
  }) => caller.callServerEndpoint<_i4ga3i59.Vehicle>(
    'ridesureAuth',
    'registerVehicle',
    {
      'make': make,
      'model': model,
      'color': color,
      'plateNumber': plateNumber,
      'seatCapacity': seatCapacity,
      'fuelType': fuelType,
      'co2GramsPerKm': co2GramsPerKm,
    },
  );

  /// Separate Driver Registration endpoint (enforces `UserRole.driver`,
  /// never allows self-assignment to `admin`, and registers the vehicle).
  _ida.Future<_iv4zf48g.UserProfile> registerDriver({
    required String fullName,
    String? phone,
    required _i8l0wd8t.CommuterType commuterType,
    String? organization,
    required String originLabel,
    required double originLat,
    required double originLng,
    required String destinationLabel,
    required double destinationLat,
    required double destinationLng,
    required String preferredDepartureTime,
    String? returnTime,
    required String operatingDays,
    String? emergencyContactName,
    String? emergencyContactPhone,
    required String vehicleMake,
    required String vehicleModel,
    required String vehicleColor,
    required String plateNumber,
    required int totalSeats,
  }) => caller.callServerEndpoint<_iv4zf48g.UserProfile>(
    'ridesureAuth',
    'registerDriver',
    {
      'fullName': fullName,
      'phone': phone,
      'commuterType': commuterType,
      'organization': organization,
      'originLabel': originLabel,
      'originLat': originLat,
      'originLng': originLng,
      'destinationLabel': destinationLabel,
      'destinationLat': destinationLat,
      'destinationLng': destinationLng,
      'preferredDepartureTime': preferredDepartureTime,
      'returnTime': returnTime,
      'operatingDays': operatingDays,
      'emergencyContactName': emergencyContactName,
      'emergencyContactPhone': emergencyContactPhone,
      'vehicleMake': vehicleMake,
      'vehicleModel': vehicleModel,
      'vehicleColor': vehicleColor,
      'plateNumber': plateNumber,
      'totalSeats': totalSeats,
    },
  );

  /// Separate Commuter Registration endpoint (enforces `UserRole.passenger`,
  /// never allows self-assignment to `admin`).
  _ida.Future<_iv4zf48g.UserProfile> registerCommuter({
    required String fullName,
    String? phone,
    required _i8l0wd8t.CommuterType commuterType,
    String? organization,
    required String pickupLabel,
    required double pickupLat,
    required double pickupLng,
    required String destinationLabel,
    required double destinationLat,
    required double destinationLng,
    required String preferredDepartureTime,
    required String operatingDays,
    required double maxDetourKm,
    String? emergencyContactName,
    String? emergencyContactPhone,
  }) => caller.callServerEndpoint<_iv4zf48g.UserProfile>(
    'ridesureAuth',
    'registerCommuter',
    {
      'fullName': fullName,
      'phone': phone,
      'commuterType': commuterType,
      'organization': organization,
      'pickupLabel': pickupLabel,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'destinationLabel': destinationLabel,
      'destinationLat': destinationLat,
      'destinationLng': destinationLng,
      'preferredDepartureTime': preferredDepartureTime,
      'operatingDays': operatingDays,
      'maxDetourKm': maxDetourKm,
      'emergencyContactName': emergencyContactName,
      'emergencyContactPhone': emergencyContactPhone,
    },
  );

  /// Updates privacy, location-sharing consent, and emergency contact settings.
  _ida.Future<_iv4zf48g.UserProfile> updateAccountSettings({
    required bool notificationsEnabled,
    required bool locationSharingConsent,
    String? emergencyContactName,
    String? emergencyContactPhone,
    double? maxDetourKm,
  }) => caller.callServerEndpoint<_iv4zf48g.UserProfile>(
    'ridesureAuth',
    'updateAccountSettings',
    {
      'notificationsEnabled': notificationsEnabled,
      'locationSharingConsent': locationSharingConsent,
      'emergencyContactName': emergencyContactName,
      'emergencyContactPhone': emergencyContactPhone,
      'maxDetourKm': maxDetourKm,
    },
  );

  _ida.Future<List<_i4ga3i59.Vehicle>> listMyVehicles() =>
      caller.callServerEndpoint<List<_i4ga3i59.Vehicle>>(
        'ridesureAuth',
        'listMyVehicles',
        {},
      );

  /// Fetches the hydrated home dashboard snapshot from live PostgreSQL state.
  _ida.Future<_iqydbmjh.CommuteDashboardSnapshot> getDashboard() =>
      caller.callServerEndpoint<_iqydbmjh.CommuteDashboardSnapshot>(
        'ridesureAuth',
        'getDashboard',
        {},
      );

  /// DEVELOPMENT/DEMO ONLY sign-in issuing a genuine Serverpod auth token for
  /// seeded demo accounts (`passenger`, `driver`, `admin`). Blocked in production.
  _ida.Future<_iacc.AuthSuccess> demoSignIn({required String roleKey}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'ridesureAuth',
        'demoSignIn',
        {'roleKey': roleKey},
      );

  /// Public Email + Username + Password registration (no OTP code).
  /// Never allows self-assigning `admin` role.
  _ida.Future<_iacc.AuthSuccess> registerWithEmailPassword({
    required String email,
    required String username,
    required String password,
    required String roleKey,
    String? fullName,
    String? phone,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'ridesureAuth',
    'registerWithEmailPassword',
    {
      'email': email,
      'username': username,
      'password': password,
      'roleKey': roleKey,
      'fullName': fullName,
      'phone': phone,
    },
  );

  /// Authenticates a registered user by email OR username and password.
  /// Role is always read from PostgreSQL, never trusted from client.
  _ida.Future<_iacc.AuthSuccess> loginWithEmailPassword({
    required String identifier,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'ridesureAuth',
    'loginWithEmailPassword',
    {
      'identifier': identifier,
      'password': password,
    },
  );

  /// Updates the authenticated driver's online/offline availability in PostgreSQL.
  _ida.Future<_iv4zf48g.UserProfile> setDriverAvailability(bool isOnline) =>
      caller.callServerEndpoint<_iv4zf48g.UserProfile>(
        'ridesureAuth',
        'setDriverAvailability',
        {'isOnline': isOnline},
      );
}

/// TrustScore (M6), Predictive Reliability Intelligence (M1), Driver
/// Performance Analytics, and Gamified Rewards endpoint.
/// {@category Endpoint}
class EndpointTrust extends _isc.EndpointRef {
  EndpointTrust(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'trust';

  _ida.Future<_iz1y8v0k.TrustSummary> getMyTrustSummary() =>
      caller.callServerEndpoint<_iz1y8v0k.TrustSummary>(
        'trust',
        'getMyTrustSummary',
        {},
      );

  _ida.Future<_iezvbrzc.PredictionRecord> getMyRiskAssessment() =>
      caller.callServerEndpoint<_iezvbrzc.PredictionRecord>(
        'trust',
        'getMyRiskAssessment',
        {},
      );

  /// Computes real PostgreSQL driver punctuality, seat utilization & SDG metrics.
  _ida.Future<_iaqgy6kn.DriverPerformanceSummary> getDriverPerformance() =>
      caller.callServerEndpoint<_iaqgy6kn.DriverPerformanceSummary>(
        'trust',
        'getDriverPerformance',
        {},
      );

  /// Syncs verified achievement badges and returns gamified rewards + leaderboard.
  _ida.Future<_ibvz1n9x.RewardsSummary> getRewardsSummary() =>
      caller.callServerEndpoint<_ibvz1n9x.RewardsSummary>(
        'trust',
        'getRewardsSummary',
        {},
      );

  /// Real PostgreSQL Driver Dashboard summary for Phase 1 Driver Portal.
  _ida.Future<_ihsueavx.DriverDashboardSummary> getDriverDashboardSummary() =>
      caller.callServerEndpoint<_ihsueavx.DriverDashboardSummary>(
        'trust',
        'getDriverDashboardSummary',
        {},
      );

  /// Returns the authenticated user's immutable ReliabilityPointLedger entries.
  _ida.Future<List<_il00ybk4.ReliabilityPointLedger>>
  getMyReliabilityLedger() =>
      caller.callServerEndpoint<List<_il00ybk4.ReliabilityPointLedger>>(
        'trust',
        'getMyReliabilityLedger',
        {},
      );

  /// Generates or retrieves a cached ML no-show prediction for a driver's ride.
  _ida.Future<_i2ibgn7n.NoShowPrediction> predictRideNoShow(
    int rideId, {
    required bool forceRefresh,
  }) => caller.callServerEndpoint<_i2ibgn7n.NoShowPrediction>(
    'trust',
    'predictRideNoShow',
    {
      'rideId': rideId,
      'forceRefresh': forceRefresh,
    },
  );

  /// Lists persisted ML no-show predictions for the signed-in driver's rides.
  _ida.Future<List<_i2ibgn7n.NoShowPrediction>> listDriverNoShowPredictions() =>
      caller.callServerEndpoint<List<_i2ibgn7n.NoShowPrediction>>(
        'trust',
        'listDriverNoShowPredictions',
        {},
      );
}

/// Authenticated Voice Assistant endpoint backed by the live Gnani Vachana v3
/// adapter (with automatic `gnani-dev-fallback` when credentials are absent).
/// {@category Endpoint}
class EndpointVoice extends _isc.EndpointRef {
  EndpointVoice(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'voice';

  _ida.Future<_ij96yqhc.VoiceCommandResponse> sendCommand({
    required String transcript,
    required String locale,
    required bool confirmed,
  }) => caller.callServerEndpoint<_ij96yqhc.VoiceCommandResponse>(
    'voice',
    'sendCommand',
    {
      'transcript': transcript,
      'locale': locale,
      'confirmed': confirmed,
    },
  );

  /// Transcribes short audio clips (≤ 30s) via Gnani Prisma v3.0 STT.
  _ida.Future<String?> transcribeAudio({
    required String audioBase64,
    required String fileName,
    required String locale,
  }) => caller.callServerEndpoint<String?>(
    'voice',
    'transcribeAudio',
    {
      'audioBase64': audioBase64,
      'fileName': fileName,
      'locale': locale,
    },
  );

  /// Synthesizes text to speech via Gnani Timbre v3.0 TTS.
  _ida.Future<String?> synthesizeSpeech({
    required String text,
    required String locale,
  }) => caller.callServerEndpoint<String?>(
    'voice',
    'synthesizeSpeech',
    {
      'text': text,
      'locale': locale,
    },
  );

  _ida.Future<List<_ilij71q5.VoiceInteraction>> recentHistory() =>
      caller.callServerEndpoint<List<_ilij71q5.VoiceInteraction>>(
        'voice',
        'recentHistory',
        {},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i7zoypt3.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i7zoypt3.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointAdmin admin = EndpointAdmin(this);

  late final EndpointAnalytics analytics = EndpointAnalytics(this);

  late final EndpointDemo demo = EndpointDemo(this);

  late final EndpointDispute dispute = EndpointDispute(this);

  late final EndpointEta eta = EndpointEta(this);

  late final EndpointNotification notification = EndpointNotification(this);

  late final EndpointRecovery recovery = EndpointRecovery(this);

  late final EndpointRescueNetwork rescueNetwork = EndpointRescueNetwork(this);

  late final EndpointRide ride = EndpointRide(this);

  late final EndpointRidesureAuth ridesureAuth = EndpointRidesureAuth(this);

  late final EndpointTrust trust = EndpointTrust(this);

  late final EndpointVoice voice = EndpointVoice(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'admin': admin,
    'analytics': analytics,
    'demo': demo,
    'dispute': dispute,
    'eta': eta,
    'notification': notification,
    'recovery': recovery,
    'rescueNetwork': rescueNetwork,
    'ride': ride,
    'ridesureAuth': ridesureAuth,
    'trust': trust,
    'voice': voice,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
