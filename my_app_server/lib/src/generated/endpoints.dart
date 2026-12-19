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
import 'package:my_app_server/src/generated/enums/check_in_type.dart'
    as _i88geuwh;
import 'package:my_app_server/src/generated/enums/commuter_type.dart'
    as _in67j65e;
import 'package:my_app_server/src/generated/enums/dispute_category.dart'
    as _is8wfzis;
import 'package:my_app_server/src/generated/enums/disruption_type.dart'
    as _iywejg0b;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/admin_endpoint.dart' as _i5t1w2d2;
import '../endpoints/analytics_endpoint.dart' as _ibbhv9ku;
import '../endpoints/demo_endpoint.dart' as _irow5ity;
import '../endpoints/dispute_endpoint.dart' as _i7fdsxrw;
import '../endpoints/eta_endpoint.dart' as _ir3fbgyy;
import '../endpoints/notification_endpoint.dart' as _ihb11yhk;
import '../endpoints/recovery_endpoint.dart' as _ir48irjm;
import '../endpoints/rescue_network_endpoint.dart' as _i9gci7kh;
import '../endpoints/ride_endpoint.dart' as _irslfrr6;
import '../endpoints/ridesure_auth_endpoint.dart' as _i5cdfon9;
import '../endpoints/trust_endpoint.dart' as _iz12wmdk;
import '../endpoints/voice_endpoint.dart' as _iq0gswfc;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'admin': _i5t1w2d2.AdminEndpoint()
        ..initialize(
          server,
          'admin',
          null,
        ),
      'analytics': _ibbhv9ku.AnalyticsEndpoint()
        ..initialize(
          server,
          'analytics',
          null,
        ),
      'demo': _irow5ity.DemoEndpoint()
        ..initialize(
          server,
          'demo',
          null,
        ),
      'dispute': _i7fdsxrw.DisputeEndpoint()
        ..initialize(
          server,
          'dispute',
          null,
        ),
      'eta': _ir3fbgyy.EtaEndpoint()
        ..initialize(
          server,
          'eta',
          null,
        ),
      'notification': _ihb11yhk.NotificationEndpoint()
        ..initialize(
          server,
          'notification',
          null,
        ),
      'recovery': _ir48irjm.RecoveryEndpoint()
        ..initialize(
          server,
          'recovery',
          null,
        ),
      'rescueNetwork': _i9gci7kh.RescueNetworkEndpoint()
        ..initialize(
          server,
          'rescueNetwork',
          null,
        ),
      'ride': _irslfrr6.RideEndpoint()
        ..initialize(
          server,
          'ride',
          null,
        ),
      'ridesureAuth': _i5cdfon9.RidesureAuthEndpoint()
        ..initialize(
          server,
          'ridesureAuth',
          null,
        ),
      'trust': _iz12wmdk.TrustEndpoint()
        ..initialize(
          server,
          'trust',
          null,
        ),
      'voice': _iq0gswfc.VoiceEndpoint()
        ..initialize(
          server,
          'voice',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['admin'] = _is.EndpointConnector(
      name: 'admin',
      endpoint: endpoints['admin']!,
      methodConnectors: {
        'getDashboard': _is.MethodConnector(
          name: 'getDashboard',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .getDashboard(session),
        ),
        'listUsers': _is.MethodConnector(
          name: 'listUsers',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .listUsers(session),
        ),
        'listAllDisputes': _is.MethodConnector(
          name: 'listAllDisputes',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .listAllDisputes(session),
        ),
        'listAllRides': _is.MethodConnector(
          name: 'listAllRides',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .listAllRides(session),
        ),
        'verifyDriver': _is.MethodConnector(
          name: 'verifyDriver',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'verified': _is.ParameterDescription(
              name: 'verified',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).verifyDriver(
                    session,
                    userId: params['userId'],
                    verified: params['verified'],
                  ),
        ),
        'setUserStatus': _is.MethodConnector(
          name: 'setUserStatus',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).setUserStatus(
                    session,
                    userId: params['userId'],
                    status: params['status'],
                    reason: params['reason'],
                  ),
        ),
        'getSystemConfig': _is.MethodConnector(
          name: 'getSystemConfig',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .getSystemConfig(session),
        ),
        'updateSystemConfig': _is.MethodConnector(
          name: 'updateSystemConfig',
          params: {
            'cancellationGraceMinutes': _is.ParameterDescription(
              name: 'cancellationGraceMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'maxDetourKm': _is.ParameterDescription(
              name: 'maxDetourKm',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'recoveryWindowMinutes': _is.ParameterDescription(
              name: 'recoveryWindowMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'routingProviderMode': _is.ParameterDescription(
              name: 'routingProviderMode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'autoRescueFallback': _is.ParameterDescription(
              name: 'autoRescueFallback',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .updateSystemConfig(
                    session,
                    cancellationGraceMinutes:
                        params['cancellationGraceMinutes'],
                    maxDetourKm: params['maxDetourKm'],
                    recoveryWindowMinutes: params['recoveryWindowMinutes'],
                    routingProviderMode: params['routingProviderMode'],
                    autoRescueFallback: params['autoRescueFallback'],
                  ),
        ),
        'getIntegrationStatuses': _is.MethodConnector(
          name: 'getIntegrationStatuses',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .getIntegrationStatuses(session),
        ),
        'listRecentAuditEvents': _is.MethodConnector(
          name: 'listRecentAuditEvents',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .listRecentAuditEvents(session),
        ),
        'getMlOverview': _is.MethodConnector(
          name: 'getMlOverview',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .getMlOverview(session),
        ),
      },
    );
    connectors['analytics'] = _is.EndpointConnector(
      name: 'analytics',
      endpoint: endpoints['analytics']!,
      methodConnectors: {
        'getSdgSummary': _is.MethodConnector(
          name: 'getSdgSummary',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['analytics'] as _ibbhv9ku.AnalyticsEndpoint)
                  .getSdgSummary(session),
        ),
        'getMyCarbonAvoidedKg': _is.MethodConnector(
          name: 'getMyCarbonAvoidedKg',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['analytics'] as _ibbhv9ku.AnalyticsEndpoint)
                  .getMyCarbonAvoidedKg(session),
        ),
      },
    );
    connectors['demo'] = _is.EndpointConnector(
      name: 'demo',
      endpoint: endpoints['demo']!,
      methodConnectors: {
        'ensureSeeded': _is.MethodConnector(
          name: 'ensureSeeded',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['demo'] as _irow5ity.DemoEndpoint)
                  .ensureSeeded(session),
        ),
        'runCancellationDemo': _is.MethodConnector(
          name: 'runCancellationDemo',
          params: {
            'emergencyBreakdown': _is.ParameterDescription(
              name: 'emergencyBreakdown',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['demo'] as _irow5ity.DemoEndpoint)
                  .runCancellationDemo(
                    session,
                    emergencyBreakdown: params['emergencyBreakdown'],
                  ),
        ),
      },
    );
    connectors['dispute'] = _is.EndpointConnector(
      name: 'dispute',
      endpoint: endpoints['dispute']!,
      methodConnectors: {
        'fileDispute': _is.MethodConnector(
          name: 'fileDispute',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_is8wfzis.DisputeCategory>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'againstUserId': _is.ParameterDescription(
              name: 'againstUserId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'evidenceSummary': _is.ParameterDescription(
              name: 'evidenceSummary',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dispute'] as _i7fdsxrw.DisputeEndpoint)
                  .fileDispute(
                    session,
                    rideId: params['rideId'],
                    category: params['category'],
                    description: params['description'],
                    againstUserId: params['againstUserId'],
                    evidenceSummary: params['evidenceSummary'],
                  ),
        ),
        'myDisputes': _is.MethodConnector(
          name: 'myDisputes',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dispute'] as _i7fdsxrw.DisputeEndpoint)
                  .myDisputes(session),
        ),
        'appealDispute': _is.MethodConnector(
          name: 'appealDispute',
          params: {
            'disputeId': _is.ParameterDescription(
              name: 'disputeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'appealNote': _is.ParameterDescription(
              name: 'appealNote',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dispute'] as _i7fdsxrw.DisputeEndpoint)
                  .appealDispute(
                    session,
                    disputeId: params['disputeId'],
                    appealNote: params['appealNote'],
                  ),
        ),
        'getAuditTrail': _is.MethodConnector(
          name: 'getAuditTrail',
          params: {
            'disputeId': _is.ParameterDescription(
              name: 'disputeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dispute'] as _i7fdsxrw.DisputeEndpoint)
                  .getAuditTrail(
                    session,
                    params['disputeId'],
                  ),
        ),
        'resolveDispute': _is.MethodConnector(
          name: 'resolveDispute',
          params: {
            'disputeId': _is.ParameterDescription(
              name: 'disputeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'upheld': _is.ParameterDescription(
              name: 'upheld',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'resolutionNote': _is.ParameterDescription(
              name: 'resolutionNote',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'trustDelta': _is.ParameterDescription(
              name: 'trustDelta',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dispute'] as _i7fdsxrw.DisputeEndpoint)
                  .resolveDispute(
                    session,
                    disputeId: params['disputeId'],
                    upheld: params['upheld'],
                    resolutionNote: params['resolutionNote'],
                    trustDelta: params['trustDelta'],
                  ),
        ),
      },
    );
    connectors['eta'] = _is.EndpointConnector(
      name: 'eta',
      endpoint: endpoints['eta']!,
      methodConnectors: {
        'getMapConfig': _is.MethodConnector(
          name: 'getMapConfig',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['eta'] as _ir3fbgyy.EtaEndpoint)
                  .getMapConfig(session),
        ),
        'calculateRoute': _is.MethodConnector(
          name: 'calculateRoute',
          params: {
            'originLat': _is.ParameterDescription(
              name: 'originLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'originLng': _is.ParameterDescription(
              name: 'originLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'destinationLat': _is.ParameterDescription(
              name: 'destinationLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'destinationLng': _is.ParameterDescription(
              name: 'destinationLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['eta'] as _ir3fbgyy.EtaEndpoint).calculateRoute(
                    session,
                    originLat: params['originLat'],
                    originLng: params['originLng'],
                    destinationLat: params['destinationLat'],
                    destinationLng: params['destinationLng'],
                  ),
        ),
        'searchPlaces': _is.MethodConnector(
          name: 'searchPlaces',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['eta'] as _ir3fbgyy.EtaEndpoint).searchPlaces(
                    session,
                    params['query'],
                  ),
        ),
        'getRideEta': _is.MethodConnector(
          name: 'getRideEta',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['eta'] as _ir3fbgyy.EtaEndpoint).getRideEta(
                session,
                params['rideId'],
              ),
        ),
        'updateDriverLocation': _is.MethodConnector(
          name: 'updateDriverLocation',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'lat': _is.ParameterDescription(
              name: 'lat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'lng': _is.ParameterDescription(
              name: 'lng',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['eta'] as _ir3fbgyy.EtaEndpoint)
                  .updateDriverLocation(
                    session,
                    rideId: params['rideId'],
                    lat: params['lat'],
                    lng: params['lng'],
                  ),
        ),
        'reportDelay': _is.MethodConnector(
          name: 'reportDelay',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'delayMinutes': _is.ParameterDescription(
              name: 'delayMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['eta'] as _ir3fbgyy.EtaEndpoint).reportDelay(
                    session,
                    rideId: params['rideId'],
                    delayMinutes: params['delayMinutes'],
                    reason: params['reason'],
                  ),
        ),
        'startLocationSimulation': _is.MethodConnector(
          name: 'startLocationSimulation',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['eta'] as _ir3fbgyy.EtaEndpoint)
                  .startLocationSimulation(
                    session,
                    params['rideId'],
                  ),
        ),
        'advanceLocationSimulation': _is.MethodConnector(
          name: 'advanceLocationSimulation',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'stepIncrement': _is.ParameterDescription(
              name: 'stepIncrement',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['eta'] as _ir3fbgyy.EtaEndpoint)
                  .advanceLocationSimulation(
                    session,
                    params['rideId'],
                    stepIncrement: params['stepIncrement'],
                  ),
        ),
        'stopLocationSimulation': _is.MethodConnector(
          name: 'stopLocationSimulation',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['eta'] as _ir3fbgyy.EtaEndpoint)
                  .stopLocationSimulation(
                    session,
                    params['rideId'],
                  ),
        ),
      },
    );
    connectors['notification'] = _is.EndpointConnector(
      name: 'notification',
      endpoint: endpoints['notification']!,
      methodConnectors: {
        'listMyNotifications': _is.MethodConnector(
          name: 'listMyNotifications',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihb11yhk.NotificationEndpoint)
                      .listMyNotifications(
                        session,
                        limit: params['limit'],
                      ),
        ),
        'markAsRead': _is.MethodConnector(
          name: 'markAsRead',
          params: {
            'notificationId': _is.ParameterDescription(
              name: 'notificationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihb11yhk.NotificationEndpoint)
                      .markAsRead(
                        session,
                        params['notificationId'],
                      ),
        ),
        'markAllAsRead': _is.MethodConnector(
          name: 'markAllAsRead',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihb11yhk.NotificationEndpoint)
                      .markAllAsRead(session),
        ),
        'events': _is.MethodStreamConnector(
          name: 'events',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['notification'] as _ihb11yhk.NotificationEndpoint)
                  .events(session),
        ),
        'rideEvents': _is.MethodStreamConnector(
          name: 'rideEvents',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['notification'] as _ihb11yhk.NotificationEndpoint)
                  .rideEvents(
                    session,
                    params['rideId'],
                  ),
        ),
      },
    );
    connectors['recovery'] = _is.EndpointConnector(
      name: 'recovery',
      endpoint: endpoints['recovery']!,
      methodConnectors: {
        'listActiveRecoveries': _is.MethodConnector(
          name: 'listActiveRecoveries',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['recovery'] as _ir48irjm.RecoveryEndpoint)
                  .listActiveRecoveries(session),
        ),
        'getRecoverySnapshot': _is.MethodConnector(
          name: 'getRecoverySnapshot',
          params: {
            'recoveryRequestId': _is.ParameterDescription(
              name: 'recoveryRequestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['recovery'] as _ir48irjm.RecoveryEndpoint)
                  .getRecoverySnapshot(
                    session,
                    params['recoveryRequestId'],
                  ),
        ),
        'myPendingRecommendations': _is.MethodConnector(
          name: 'myPendingRecommendations',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['recovery'] as _ir48irjm.RecoveryEndpoint)
                  .myPendingRecommendations(session),
        ),
        'respondToRecommendation': _is.MethodConnector(
          name: 'respondToRecommendation',
          params: {
            'recommendationId': _is.ParameterDescription(
              name: 'recommendationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'accept': _is.ParameterDescription(
              name: 'accept',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['recovery'] as _ir48irjm.RecoveryEndpoint)
                  .respondToRecommendation(
                    session,
                    recommendationId: params['recommendationId'],
                    accept: params['accept'],
                  ),
        ),
        'reportEmergency': _is.MethodConnector(
          name: 'reportEmergency',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'disruptionType': _is.ParameterDescription(
              name: 'disruptionType',
              type: _is.getType<_iywejg0b.DisruptionType>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['recovery'] as _ir48irjm.RecoveryEndpoint)
                  .reportEmergency(
                    session,
                    rideId: params['rideId'],
                    disruptionType: params['disruptionType'],
                    description: params['description'],
                  ),
        ),
      },
    );
    connectors['rescueNetwork'] = _is.EndpointConnector(
      name: 'rescueNetwork',
      endpoint: endpoints['rescueNetwork']!,
      methodConnectors: {
        'listGroups': _is.MethodConnector(
          name: 'listGroups',
          params: {
            'corridorCode': _is.ParameterDescription(
              name: 'corridorCode',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'commuterType': _is.ParameterDescription(
              name: 'commuterType',
              type: _is.getType<_in67j65e.CommuterType?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rescueNetwork']
                          as _i9gci7kh.RescueNetworkEndpoint)
                      .listGroups(
                        session,
                        corridorCode: params['corridorCode'],
                        commuterType: params['commuterType'],
                      ),
        ),
        'getGroupDetail': _is.MethodConnector(
          name: 'getGroupDetail',
          params: {
            'groupId': _is.ParameterDescription(
              name: 'groupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rescueNetwork']
                          as _i9gci7kh.RescueNetworkEndpoint)
                      .getGroupDetail(
                        session,
                        params['groupId'],
                      ),
        ),
        'createGroup': _is.MethodConnector(
          name: 'createGroup',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'corridorCode': _is.ParameterDescription(
              name: 'corridorCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'commuterType': _is.ParameterDescription(
              name: 'commuterType',
              type: _is.getType<_in67j65e.CommuterType>(),
              nullable: false,
            ),
            'originLabel': _is.ParameterDescription(
              name: 'originLabel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'destinationLabel': _is.ParameterDescription(
              name: 'destinationLabel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'departureWindow': _is.ParameterDescription(
              name: 'departureWindow',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'isPrimary': _is.ParameterDescription(
              name: 'isPrimary',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'hasBackupVehicle': _is.ParameterDescription(
              name: 'hasBackupVehicle',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'backupSeatCapacity': _is.ParameterDescription(
              name: 'backupSeatCapacity',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rescueNetwork']
                          as _i9gci7kh.RescueNetworkEndpoint)
                      .createGroup(
                        session,
                        name: params['name'],
                        corridorCode: params['corridorCode'],
                        commuterType: params['commuterType'],
                        originLabel: params['originLabel'],
                        destinationLabel: params['destinationLabel'],
                        departureWindow: params['departureWindow'],
                        isPrimary: params['isPrimary'],
                        hasBackupVehicle: params['hasBackupVehicle'],
                        backupSeatCapacity: params['backupSeatCapacity'],
                      ),
        ),
        'joinGroup': _is.MethodConnector(
          name: 'joinGroup',
          params: {
            'groupId': _is.ParameterDescription(
              name: 'groupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'hasBackupVehicle': _is.ParameterDescription(
              name: 'hasBackupVehicle',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'backupSeatCapacity': _is.ParameterDescription(
              name: 'backupSeatCapacity',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rescueNetwork']
                          as _i9gci7kh.RescueNetworkEndpoint)
                      .joinGroup(
                        session,
                        groupId: params['groupId'],
                        hasBackupVehicle: params['hasBackupVehicle'],
                        backupSeatCapacity: params['backupSeatCapacity'],
                      ),
        ),
        'leaveGroup': _is.MethodConnector(
          name: 'leaveGroup',
          params: {
            'groupId': _is.ParameterDescription(
              name: 'groupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rescueNetwork']
                          as _i9gci7kh.RescueNetworkEndpoint)
                      .leaveGroup(
                        session,
                        params['groupId'],
                      ),
        ),
      },
    );
    connectors['ride'] = _is.EndpointConnector(
      name: 'ride',
      endpoint: endpoints['ride']!,
      methodConnectors: {
        'listRoutes': _is.MethodConnector(
          name: 'listRoutes',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _irslfrr6.RideEndpoint)
                  .listRoutes(session),
        ),
        'createRide': _is.MethodConnector(
          name: 'createRide',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'corridorCode': _is.ParameterDescription(
              name: 'corridorCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'originLabel': _is.ParameterDescription(
              name: 'originLabel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'originLat': _is.ParameterDescription(
              name: 'originLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'originLng': _is.ParameterDescription(
              name: 'originLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'destinationLabel': _is.ParameterDescription(
              name: 'destinationLabel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'destinationLat': _is.ParameterDescription(
              name: 'destinationLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'destinationLng': _is.ParameterDescription(
              name: 'destinationLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'departureTime': _is.ParameterDescription(
              name: 'departureTime',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'totalSeats': _is.ParameterDescription(
              name: 'totalSeats',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'vehicleId': _is.ParameterDescription(
              name: 'vehicleId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'routeId': _is.ParameterDescription(
              name: 'routeId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'isRecurring': _is.ParameterDescription(
              name: 'isRecurring',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'recurrenceDays': _is.ParameterDescription(
              name: 'recurrenceDays',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'maxDetourKm': _is.ParameterDescription(
              name: 'maxDetourKm',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).createRide(
                    session,
                    title: params['title'],
                    corridorCode: params['corridorCode'],
                    originLabel: params['originLabel'],
                    originLat: params['originLat'],
                    originLng: params['originLng'],
                    destinationLabel: params['destinationLabel'],
                    destinationLat: params['destinationLat'],
                    destinationLng: params['destinationLng'],
                    departureTime: params['departureTime'],
                    totalSeats: params['totalSeats'],
                    vehicleId: params['vehicleId'],
                    routeId: params['routeId'],
                    isRecurring: params['isRecurring'],
                    recurrenceDays: params['recurrenceDays'],
                    maxDetourKm: params['maxDetourKm'],
                  ),
        ),
        'searchRides': _is.MethodConnector(
          name: 'searchRides',
          params: {
            'pickupLat': _is.ParameterDescription(
              name: 'pickupLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'pickupLng': _is.ParameterDescription(
              name: 'pickupLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'dropLat': _is.ParameterDescription(
              name: 'dropLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'dropLng': _is.ParameterDescription(
              name: 'dropLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'desiredDeparture': _is.ParameterDescription(
              name: 'desiredDeparture',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'corridorCode': _is.ParameterDescription(
              name: 'corridorCode',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'maxDetourKm': _is.ParameterDescription(
              name: 'maxDetourKm',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).searchRides(
                    session,
                    pickupLat: params['pickupLat'],
                    pickupLng: params['pickupLng'],
                    dropLat: params['dropLat'],
                    dropLng: params['dropLng'],
                    desiredDeparture: params['desiredDeparture'],
                    corridorCode: params['corridorCode'],
                    maxDetourKm: params['maxDetourKm'],
                  ),
        ),
        'listActiveRides': _is.MethodConnector(
          name: 'listActiveRides',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _irslfrr6.RideEndpoint)
                  .listActiveRides(session),
        ),
        'myDriverRides': _is.MethodConnector(
          name: 'myDriverRides',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _irslfrr6.RideEndpoint)
                  .myDriverRides(session),
        ),
        'myParticipations': _is.MethodConnector(
          name: 'myParticipations',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _irslfrr6.RideEndpoint)
                  .myParticipations(session),
        ),
        'getRideParticipants': _is.MethodConnector(
          name: 'getRideParticipants',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _irslfrr6.RideEndpoint)
                  .getRideParticipants(
                    session,
                    params['rideId'],
                  ),
        ),
        'joinRide': _is.MethodConnector(
          name: 'joinRide',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pickupLabel': _is.ParameterDescription(
              name: 'pickupLabel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'pickupLat': _is.ParameterDescription(
              name: 'pickupLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'pickupLng': _is.ParameterDescription(
              name: 'pickupLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'dropLabel': _is.ParameterDescription(
              name: 'dropLabel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'dropLat': _is.ParameterDescription(
              name: 'dropLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'dropLng': _is.ParameterDescription(
              name: 'dropLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'autoConfirm': _is.ParameterDescription(
              name: 'autoConfirm',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _irslfrr6.RideEndpoint).joinRide(
                session,
                rideId: params['rideId'],
                pickupLabel: params['pickupLabel'],
                pickupLat: params['pickupLat'],
                pickupLng: params['pickupLng'],
                dropLabel: params['dropLabel'],
                dropLat: params['dropLat'],
                dropLng: params['dropLng'],
                autoConfirm: params['autoConfirm'],
              ),
        ),
        'respondToRequest': _is.MethodConnector(
          name: 'respondToRequest',
          params: {
            'participantId': _is.ParameterDescription(
              name: 'participantId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'approve': _is.ParameterDescription(
              name: 'approve',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _irslfrr6.RideEndpoint)
                  .respondToRequest(
                    session,
                    participantId: params['participantId'],
                    approve: params['approve'],
                  ),
        ),
        'checkIn': _is.MethodConnector(
          name: 'checkIn',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'checkInType': _is.ParameterDescription(
              name: 'checkInType',
              type: _is.getType<_i88geuwh.CheckInType>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'lat': _is.ParameterDescription(
              name: 'lat',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'lng': _is.ParameterDescription(
              name: 'lng',
              type: _is.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _irslfrr6.RideEndpoint).checkIn(
                session,
                rideId: params['rideId'],
                checkInType: params['checkInType'],
                note: params['note'],
                lat: params['lat'],
                lng: params['lng'],
              ),
        ),
        'getRideCheckIns': _is.MethodConnector(
          name: 'getRideCheckIns',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).getRideCheckIns(
                    session,
                    params['rideId'],
                  ),
        ),
        'completeRide': _is.MethodConnector(
          name: 'completeRide',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).completeRide(
                    session,
                    params['rideId'],
                  ),
        ),
        'cancelMySeat': _is.MethodConnector(
          name: 'cancelMySeat',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).cancelMySeat(
                    session,
                    params['rideId'],
                  ),
        ),
        'cancelRide': _is.MethodConnector(
          name: 'cancelRide',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).cancelRide(
                    session,
                    rideId: params['rideId'],
                    reason: params['reason'],
                  ),
        ),
      },
    );
    connectors['ridesureAuth'] = _is.EndpointConnector(
      name: 'ridesureAuth',
      endpoint: endpoints['ridesureAuth']!,
      methodConnectors: {
        'getMyProfile': _is.MethodConnector(
          name: 'getMyProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ridesureAuth'] as _i5cdfon9.RidesureAuthEndpoint)
                      .getMyProfile(session),
        ),
        'upsertMyProfile': _is.MethodConnector(
          name: 'upsertMyProfile',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'commuterType': _is.ParameterDescription(
              name: 'commuterType',
              type: _is.getType<_in67j65e.CommuterType>(),
              nullable: false,
            ),
            'organization': _is.ParameterDescription(
              name: 'organization',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'homeLabel': _is.ParameterDescription(
              name: 'homeLabel',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'homeLat': _is.ParameterDescription(
              name: 'homeLat',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'homeLng': _is.ParameterDescription(
              name: 'homeLng',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'destinationLabel': _is.ParameterDescription(
              name: 'destinationLabel',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'destinationLat': _is.ParameterDescription(
              name: 'destinationLat',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'destinationLng': _is.ParameterDescription(
              name: 'destinationLng',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'preferredDepartureTime': _is.ParameterDescription(
              name: 'preferredDepartureTime',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'maxDetourKm': _is.ParameterDescription(
              name: 'maxDetourKm',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'emergencyContactName': _is.ParameterDescription(
              name: 'emergencyContactName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'emergencyContactPhone': _is.ParameterDescription(
              name: 'emergencyContactPhone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'notificationsEnabled': _is.ParameterDescription(
              name: 'notificationsEnabled',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ridesureAuth'] as _i5cdfon9.RidesureAuthEndpoint)
                      .upsertMyProfile(
                        session,
                        fullName: params['fullName'],
                        phone: params['phone'],
                        commuterType: params['commuterType'],
                        organization: params['organization'],
                        homeLabel: params['homeLabel'],
                        homeLat: params['homeLat'],
                        homeLng: params['homeLng'],
                        destinationLabel: params['destinationLabel'],
                        destinationLat: params['destinationLat'],
                        destinationLng: params['destinationLng'],
                        preferredDepartureTime:
                            params['preferredDepartureTime'],
                        maxDetourKm: params['maxDetourKm'],
                        emergencyContactName: params['emergencyContactName'],
                        emergencyContactPhone: params['emergencyContactPhone'],
                        notificationsEnabled: params['notificationsEnabled'],
                      ),
        ),
        'registerVehicle': _is.MethodConnector(
          name: 'registerVehicle',
          params: {
            'make': _is.ParameterDescription(
              name: 'make',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'model': _is.ParameterDescription(
              name: 'model',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'color': _is.ParameterDescription(
              name: 'color',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'plateNumber': _is.ParameterDescription(
              name: 'plateNumber',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'seatCapacity': _is.ParameterDescription(
              name: 'seatCapacity',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'fuelType': _is.ParameterDescription(
              name: 'fuelType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'co2GramsPerKm': _is.ParameterDescription(
              name: 'co2GramsPerKm',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ridesureAuth'] as _i5cdfon9.RidesureAuthEndpoint)
                      .registerVehicle(
                        session,
                        make: params['make'],
                        model: params['model'],
                        color: params['color'],
                        plateNumber: params['plateNumber'],
                        seatCapacity: params['seatCapacity'],
                        fuelType: params['fuelType'],
                        co2GramsPerKm: params['co2GramsPerKm'],
                      ),
        ),
        'registerDriver': _is.MethodConnector(
          name: 'registerDriver',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'commuterType': _is.ParameterDescription(
              name: 'commuterType',
              type: _is.getType<_in67j65e.CommuterType>(),
              nullable: false,
            ),
            'organization': _is.ParameterDescription(
              name: 'organization',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'originLabel': _is.ParameterDescription(
              name: 'originLabel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'originLat': _is.ParameterDescription(
              name: 'originLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'originLng': _is.ParameterDescription(
              name: 'originLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'destinationLabel': _is.ParameterDescription(
              name: 'destinationLabel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'destinationLat': _is.ParameterDescription(
              name: 'destinationLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'destinationLng': _is.ParameterDescription(
              name: 'destinationLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'preferredDepartureTime': _is.ParameterDescription(
              name: 'preferredDepartureTime',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'returnTime': _is.ParameterDescription(
              name: 'returnTime',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'operatingDays': _is.ParameterDescription(
              name: 'operatingDays',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'emergencyContactName': _is.ParameterDescription(
              name: 'emergencyContactName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'emergencyContactPhone': _is.ParameterDescription(
              name: 'emergencyContactPhone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'vehicleMake': _is.ParameterDescription(
              name: 'vehicleMake',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'vehicleModel': _is.ParameterDescription(
              name: 'vehicleModel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'vehicleColor': _is.ParameterDescription(
              name: 'vehicleColor',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'plateNumber': _is.ParameterDescription(
              name: 'plateNumber',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'totalSeats': _is.ParameterDescription(
              name: 'totalSeats',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ridesureAuth'] as _i5cdfon9.RidesureAuthEndpoint)
                      .registerDriver(
                        session,
                        fullName: params['fullName'],
                        phone: params['phone'],
                        commuterType: params['commuterType'],
                        organization: params['organization'],
                        originLabel: params['originLabel'],
                        originLat: params['originLat'],
                        originLng: params['originLng'],
                        destinationLabel: params['destinationLabel'],
                        destinationLat: params['destinationLat'],
                        destinationLng: params['destinationLng'],
                        preferredDepartureTime:
                            params['preferredDepartureTime'],
                        returnTime: params['returnTime'],
                        operatingDays: params['operatingDays'],
                        emergencyContactName: params['emergencyContactName'],
                        emergencyContactPhone: params['emergencyContactPhone'],
                        vehicleMake: params['vehicleMake'],
                        vehicleModel: params['vehicleModel'],
                        vehicleColor: params['vehicleColor'],
                        plateNumber: params['plateNumber'],
                        totalSeats: params['totalSeats'],
                      ),
        ),
        'registerCommuter': _is.MethodConnector(
          name: 'registerCommuter',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'commuterType': _is.ParameterDescription(
              name: 'commuterType',
              type: _is.getType<_in67j65e.CommuterType>(),
              nullable: false,
            ),
            'organization': _is.ParameterDescription(
              name: 'organization',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'pickupLabel': _is.ParameterDescription(
              name: 'pickupLabel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'pickupLat': _is.ParameterDescription(
              name: 'pickupLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'pickupLng': _is.ParameterDescription(
              name: 'pickupLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'destinationLabel': _is.ParameterDescription(
              name: 'destinationLabel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'destinationLat': _is.ParameterDescription(
              name: 'destinationLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'destinationLng': _is.ParameterDescription(
              name: 'destinationLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'preferredDepartureTime': _is.ParameterDescription(
              name: 'preferredDepartureTime',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'operatingDays': _is.ParameterDescription(
              name: 'operatingDays',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'maxDetourKm': _is.ParameterDescription(
              name: 'maxDetourKm',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'emergencyContactName': _is.ParameterDescription(
              name: 'emergencyContactName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'emergencyContactPhone': _is.ParameterDescription(
              name: 'emergencyContactPhone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ridesureAuth'] as _i5cdfon9.RidesureAuthEndpoint)
                      .registerCommuter(
                        session,
                        fullName: params['fullName'],
                        phone: params['phone'],
                        commuterType: params['commuterType'],
                        organization: params['organization'],
                        pickupLabel: params['pickupLabel'],
                        pickupLat: params['pickupLat'],
                        pickupLng: params['pickupLng'],
                        destinationLabel: params['destinationLabel'],
                        destinationLat: params['destinationLat'],
                        destinationLng: params['destinationLng'],
                        preferredDepartureTime:
                            params['preferredDepartureTime'],
                        operatingDays: params['operatingDays'],
                        maxDetourKm: params['maxDetourKm'],
                        emergencyContactName: params['emergencyContactName'],
                        emergencyContactPhone: params['emergencyContactPhone'],
                      ),
        ),
        'updateAccountSettings': _is.MethodConnector(
          name: 'updateAccountSettings',
          params: {
            'notificationsEnabled': _is.ParameterDescription(
              name: 'notificationsEnabled',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'locationSharingConsent': _is.ParameterDescription(
              name: 'locationSharingConsent',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'emergencyContactName': _is.ParameterDescription(
              name: 'emergencyContactName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'emergencyContactPhone': _is.ParameterDescription(
              name: 'emergencyContactPhone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'maxDetourKm': _is.ParameterDescription(
              name: 'maxDetourKm',
              type: _is.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ridesureAuth'] as _i5cdfon9.RidesureAuthEndpoint)
                      .updateAccountSettings(
                        session,
                        notificationsEnabled: params['notificationsEnabled'],
                        locationSharingConsent:
                            params['locationSharingConsent'],
                        emergencyContactName: params['emergencyContactName'],
                        emergencyContactPhone: params['emergencyContactPhone'],
                        maxDetourKm: params['maxDetourKm'],
                      ),
        ),
        'listMyVehicles': _is.MethodConnector(
          name: 'listMyVehicles',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ridesureAuth'] as _i5cdfon9.RidesureAuthEndpoint)
                      .listMyVehicles(session),
        ),
        'getDashboard': _is.MethodConnector(
          name: 'getDashboard',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ridesureAuth'] as _i5cdfon9.RidesureAuthEndpoint)
                      .getDashboard(session),
        ),
        'demoSignIn': _is.MethodConnector(
          name: 'demoSignIn',
          params: {
            'roleKey': _is.ParameterDescription(
              name: 'roleKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ridesureAuth'] as _i5cdfon9.RidesureAuthEndpoint)
                      .demoSignIn(
                        session,
                        roleKey: params['roleKey'],
                      ),
        ),
        'registerWithEmailPassword': _is.MethodConnector(
          name: 'registerWithEmailPassword',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'username': _is.ParameterDescription(
              name: 'username',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'roleKey': _is.ParameterDescription(
              name: 'roleKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ridesureAuth'] as _i5cdfon9.RidesureAuthEndpoint)
                      .registerWithEmailPassword(
                        session,
                        email: params['email'],
                        username: params['username'],
                        password: params['password'],
                        roleKey: params['roleKey'],
                        fullName: params['fullName'],
                        phone: params['phone'],
                      ),
        ),
        'loginWithEmailPassword': _is.MethodConnector(
          name: 'loginWithEmailPassword',
          params: {
            'identifier': _is.ParameterDescription(
              name: 'identifier',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ridesureAuth'] as _i5cdfon9.RidesureAuthEndpoint)
                      .loginWithEmailPassword(
                        session,
                        identifier: params['identifier'],
                        password: params['password'],
                      ),
        ),
        'setDriverAvailability': _is.MethodConnector(
          name: 'setDriverAvailability',
          params: {
            'isOnline': _is.ParameterDescription(
              name: 'isOnline',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ridesureAuth'] as _i5cdfon9.RidesureAuthEndpoint)
                      .setDriverAvailability(
                        session,
                        params['isOnline'],
                      ),
        ),
      },
    );
    connectors['trust'] = _is.EndpointConnector(
      name: 'trust',
      endpoint: endpoints['trust']!,
      methodConnectors: {
        'getMyTrustSummary': _is.MethodConnector(
          name: 'getMyTrustSummary',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trust'] as _iz12wmdk.TrustEndpoint)
                  .getMyTrustSummary(session),
        ),
        'getMyRiskAssessment': _is.MethodConnector(
          name: 'getMyRiskAssessment',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trust'] as _iz12wmdk.TrustEndpoint)
                  .getMyRiskAssessment(session),
        ),
        'getDriverPerformance': _is.MethodConnector(
          name: 'getDriverPerformance',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trust'] as _iz12wmdk.TrustEndpoint)
                  .getDriverPerformance(session),
        ),
        'getRewardsSummary': _is.MethodConnector(
          name: 'getRewardsSummary',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trust'] as _iz12wmdk.TrustEndpoint)
                  .getRewardsSummary(session),
        ),
        'getDriverDashboardSummary': _is.MethodConnector(
          name: 'getDriverDashboardSummary',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trust'] as _iz12wmdk.TrustEndpoint)
                  .getDriverDashboardSummary(session),
        ),
        'getMyReliabilityLedger': _is.MethodConnector(
          name: 'getMyReliabilityLedger',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trust'] as _iz12wmdk.TrustEndpoint)
                  .getMyReliabilityLedger(session),
        ),
        'predictRideNoShow': _is.MethodConnector(
          name: 'predictRideNoShow',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'forceRefresh': _is.ParameterDescription(
              name: 'forceRefresh',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trust'] as _iz12wmdk.TrustEndpoint)
                  .predictRideNoShow(
                    session,
                    params['rideId'],
                    forceRefresh: params['forceRefresh'],
                  ),
        ),
        'listDriverNoShowPredictions': _is.MethodConnector(
          name: 'listDriverNoShowPredictions',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trust'] as _iz12wmdk.TrustEndpoint)
                  .listDriverNoShowPredictions(session),
        ),
      },
    );
    connectors['voice'] = _is.EndpointConnector(
      name: 'voice',
      endpoint: endpoints['voice']!,
      methodConnectors: {
        'sendCommand': _is.MethodConnector(
          name: 'sendCommand',
          params: {
            'transcript': _is.ParameterDescription(
              name: 'transcript',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'locale': _is.ParameterDescription(
              name: 'locale',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'confirmed': _is.ParameterDescription(
              name: 'confirmed',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['voice'] as _iq0gswfc.VoiceEndpoint).sendCommand(
                    session,
                    transcript: params['transcript'],
                    locale: params['locale'],
                    confirmed: params['confirmed'],
                  ),
        ),
        'transcribeAudio': _is.MethodConnector(
          name: 'transcribeAudio',
          params: {
            'audioBase64': _is.ParameterDescription(
              name: 'audioBase64',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'locale': _is.ParameterDescription(
              name: 'locale',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['voice'] as _iq0gswfc.VoiceEndpoint)
                  .transcribeAudio(
                    session,
                    audioBase64: params['audioBase64'],
                    fileName: params['fileName'],
                    locale: params['locale'],
                  ),
        ),
        'synthesizeSpeech': _is.MethodConnector(
          name: 'synthesizeSpeech',
          params: {
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'locale': _is.ParameterDescription(
              name: 'locale',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['voice'] as _iq0gswfc.VoiceEndpoint)
                  .synthesizeSpeech(
                    session,
                    text: params['text'],
                    locale: params['locale'],
                  ),
        ),
        'recentHistory': _is.MethodConnector(
          name: 'recentHistory',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['voice'] as _iq0gswfc.VoiceEndpoint)
                  .recentHistory(session),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
