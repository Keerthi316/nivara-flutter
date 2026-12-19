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
import 'dart:typed_data' as _idt;
import 'package:nivara_server/src/generated/care/book_entry.dart' as _iyvxyufh;
import 'package:nivara_server/src/generated/care/decision.dart' as _i94pno4b;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../care/care_endpoint.dart' as _iuq3833a;
import '../care/companion_endpoint.dart' as _iwbtrg4g;
import '../care/device_endpoint.dart' as _ilbloxbr;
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
      'care': _iuq3833a.CareEndpoint()
        ..initialize(
          server,
          'care',
          null,
        ),
      'companion': _iwbtrg4g.CompanionEndpoint()
        ..initialize(
          server,
          'companion',
          null,
        ),
      'device': _ilbloxbr.DeviceEndpoint()
        ..initialize(
          server,
          'device',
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
    connectors['care'] = _is.EndpointConnector(
      name: 'care',
      endpoint: endpoints['care']!,
      methodConnectors: {
        'ownedProfiles': _is.MethodConnector(
          name: 'ownedProfiles',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint)
                  .ownedProfiles(session),
        ),
        'inviteCaregiver': _is.MethodConnector(
          name: 'inviteCaregiver',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['care'] as _iuq3833a.CareEndpoint).inviteCaregiver(
                    session,
                    params['id'],
                  ),
        ),
        'joinPatient': _is.MethodConnector(
          name: 'joinPatient',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['care'] as _iuq3833a.CareEndpoint).joinPatient(
                    session,
                    params['code'],
                  ),
        ),
        'seedDemo': _is.MethodConnector(
          name: 'seedDemo',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint).seedDemo(
                session,
              ),
        ),
        'identity': _is.MethodConnector(
          name: 'identity',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint).identity(
                session,
              ),
        ),
        'patients': _is.MethodConnector(
          name: 'patients',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint).patients(
                session,
              ),
        ),
        'saveProfile': _is.MethodConnector(
          name: 'saveProfile',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'preferred': _is.ParameterDescription(
              name: 'preferred',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'language': _is.ParameterDescription(
              name: 'language',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'timezone': _is.ParameterDescription(
              name: 'timezone',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['care'] as _iuq3833a.CareEndpoint).saveProfile(
                    session,
                    params['id'],
                    params['name'],
                    params['preferred'],
                    params['language'],
                    params['timezone'],
                  ),
        ),
        'team': _is.MethodConnector(
          name: 'team',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint).team(
                session,
                params['id'],
              ),
        ),
        'grant': _is.MethodConnector(
          name: 'grant',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'user': _is.ParameterDescription(
              name: 'user',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint).grant(
                session,
                params['id'],
                params['user'],
                params['role'],
              ),
        ),
        'book': _is.MethodConnector(
          name: 'book',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint).book(
                session,
                params['id'],
              ),
        ),
        'save': _is.MethodConnector(
          name: 'save',
          params: {
            'value': _is.ParameterDescription(
              name: 'value',
              type: _is.getType<_iyvxyufh.BookEntry>(),
              nullable: false,
            ),
            'version': _is.ParameterDescription(
              name: 'version',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint).save(
                session,
                params['value'],
                params['version'],
              ),
        ),
        'photo': _is.MethodConnector(
          name: 'photo',
          params: {
            'patient': _is.ParameterDescription(
              name: 'patient',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'extension': _is.ParameterDescription(
              name: 'extension',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'bytes': _is.ParameterDescription(
              name: 'bytes',
              type: _is.getType<_idt.ByteData?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint).photo(
                session,
                params['patient'],
                params['id'],
                params['extension'],
                params['bytes'],
              ),
        ),
        'image': _is.MethodConnector(
          name: 'image',
          params: {
            'patient': _is.ParameterDescription(
              name: 'patient',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint).image(
                session,
                params['patient'],
                params['id'],
              ),
        ),
        'extract': _is.MethodConnector(
          name: 'extract',
          params: {
            'patient': _is.ParameterDescription(
              name: 'patient',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'paragraph': _is.ParameterDescription(
              name: 'paragraph',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'transcript': _is.ParameterDescription(
              name: 'transcript',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'consent': _is.ParameterDescription(
              name: 'consent',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint).extract(
                session,
                params['patient'],
                params['paragraph'],
                params['transcript'],
                params['consent'],
              ),
        ),
        'approve': _is.MethodConnector(
          name: 'approve',
          params: {
            'patient': _is.ParameterDescription(
              name: 'patient',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'key': _is.ParameterDescription(
              name: 'key',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'decisions': _is.ParameterDescription(
              name: 'decisions',
              type: _is.getType<List<_i94pno4b.Decision>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint).approve(
                session,
                params['patient'],
                params['key'],
                params['decisions'],
              ),
        ),
        'issue': _is.MethodConnector(
          name: 'issue',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint).issue(
                session,
                params['id'],
              ),
        ),
        'devices': _is.MethodConnector(
          name: 'devices',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint).devices(
                session,
                params['id'],
              ),
        ),
        'revoke': _is.MethodConnector(
          name: 'revoke',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'deviceId': _is.ParameterDescription(
              name: 'deviceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint).revoke(
                session,
                params['id'],
                params['deviceId'],
              ),
        ),
        'notices': _is.MethodConnector(
          name: 'notices',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint).notices(
                session,
                params['id'],
              ),
        ),
        'remind': _is.MethodConnector(
          name: 'remind',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'at': _is.ParameterDescription(
              name: 'at',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint).remind(
                session,
                params['id'],
                params['title'],
                params['at'],
              ),
        ),
        'resolve': _is.MethodConnector(
          name: 'resolve',
          params: {
            'patient': _is.ParameterDescription(
              name: 'patient',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint).resolve(
                session,
                params['patient'],
                params['id'],
              ),
        ),
        'progress': _is.MethodConnector(
          name: 'progress',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'since': _is.ParameterDescription(
              name: 'since',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'until': _is.ParameterDescription(
              name: 'until',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['care'] as _iuq3833a.CareEndpoint).progress(
                session,
                params['id'],
                params['since'],
                params['until'],
              ),
        ),
      },
    );
    connectors['companion'] = _is.EndpointConnector(
      name: 'companion',
      endpoint: endpoints['companion']!,
      methodConnectors: {
        'album': _is.MethodConnector(
          name: 'album',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['companion'] as _iwbtrg4g.CompanionEndpoint).album(
                    session,
                    params['token'],
                  ),
        ),
        'routine': _is.MethodConnector(
          name: 'routine',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['companion'] as _iwbtrg4g.CompanionEndpoint)
                  .routine(
                    session,
                    params['token'],
                  ),
        ),
        'schedule': _is.MethodConnector(
          name: 'schedule',
          params: {
            'patient': _is.ParameterDescription(
              name: 'patient',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'recurrence': _is.ParameterDescription(
              name: 'recurrence',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'at': _is.ParameterDescription(
              name: 'at',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['companion'] as _iwbtrg4g.CompanionEndpoint)
                  .schedule(
                    session,
                    params['patient'],
                    params['id'],
                    params['title'],
                    params['category'],
                    params['recurrence'],
                    params['at'],
                  ),
        ),
        'removeReminder': _is.MethodConnector(
          name: 'removeReminder',
          params: {
            'patient': _is.ParameterDescription(
              name: 'patient',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['companion'] as _iwbtrg4g.CompanionEndpoint)
                  .removeReminder(
                    session,
                    params['patient'],
                    params['id'],
                  ),
        ),
        'complete': _is.MethodConnector(
          name: 'complete',
          params: {
            'patient': _is.ParameterDescription(
              name: 'patient',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'day': _is.ParameterDescription(
              name: 'day',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'done': _is.ParameterDescription(
              name: 'done',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['companion'] as _iwbtrg4g.CompanionEndpoint)
                  .complete(
                    session,
                    params['patient'],
                    params['token'],
                    params['id'],
                    params['day'],
                    params['done'],
                  ),
        ),
        'alertState': _is.MethodConnector(
          name: 'alertState',
          params: {
            'patient': _is.ParameterDescription(
              name: 'patient',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['companion'] as _iwbtrg4g.CompanionEndpoint)
                  .alertState(
                    session,
                    params['patient'],
                    params['id'],
                    params['status'],
                  ),
        ),
        'ask': _is.MethodConnector(
          name: 'ask',
          params: {
            'patient': _is.ParameterDescription(
              name: 'patient',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'question': _is.ParameterDescription(
              name: 'question',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['companion'] as _iwbtrg4g.CompanionEndpoint).ask(
                    session,
                    params['patient'],
                    params['token'],
                    params['question'],
                  ),
        ),
      },
    );
    connectors['device'] = _is.EndpointConnector(
      name: 'device',
      endpoint: endpoints['device']!,
      methodConnectors: {
        'tune': _is.MethodConnector(
          name: 'tune',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['device'] as _ilbloxbr.DeviceEndpoint).tune(
                session,
                params['token'],
                params['id'],
              ),
        ),
        'pair': _is.MethodConnector(
          name: 'pair',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['device'] as _ilbloxbr.DeviceEndpoint).pair(
                session,
                params['code'],
              ),
        ),
        'profile': _is.MethodConnector(
          name: 'profile',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['device'] as _ilbloxbr.DeviceEndpoint).profile(
                    session,
                    params['token'],
                  ),
        ),
        'help': _is.MethodConnector(
          name: 'help',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['device'] as _ilbloxbr.DeviceEndpoint).help(
                session,
                params['token'],
              ),
        ),
        'reminders': _is.MethodConnector(
          name: 'reminders',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['device'] as _ilbloxbr.DeviceEndpoint).reminders(
                    session,
                    params['token'],
                  ),
        ),
        'respond': _is.MethodConnector(
          name: 'respond',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'done': _is.ParameterDescription(
              name: 'done',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['device'] as _ilbloxbr.DeviceEndpoint).respond(
                    session,
                    params['token'],
                    params['id'],
                    params['done'],
                  ),
        ),
        'photo': _is.MethodConnector(
          name: 'photo',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['device'] as _ilbloxbr.DeviceEndpoint).photo(
                    session,
                    params['token'],
                    params['id'],
                  ),
        ),
        'library': _is.MethodConnector(
          name: 'library',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['device'] as _ilbloxbr.DeviceEndpoint).library(
                    session,
                    params['token'],
                  ),
        ),
        'recommend': _is.MethodConnector(
          name: 'recommend',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'mood': _is.ParameterDescription(
              name: 'mood',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'simple': _is.ParameterDescription(
              name: 'simple',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'favourite': _is.ParameterDescription(
              name: 'favourite',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['device'] as _ilbloxbr.DeviceEndpoint).recommend(
                    session,
                    params['token'],
                    params['mood'],
                    params['simple'],
                    params['favourite'],
                  ),
        ),
        'start': _is.MethodConnector(
          name: 'start',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'game': _is.ParameterDescription(
              name: 'game',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'level': _is.ParameterDescription(
              name: 'level',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'language': _is.ParameterDescription(
              name: 'language',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['device'] as _ilbloxbr.DeviceEndpoint).start(
                    session,
                    params['token'],
                    params['game'],
                    params['level'],
                    params['language'],
                  ),
        ),
        'action': _is.MethodConnector(
          name: 'action',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'key': _is.ParameterDescription(
              name: 'key',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'revision': _is.ParameterDescription(
              name: 'revision',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'move': _is.ParameterDescription(
              name: 'move',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'picks': _is.ParameterDescription(
              name: 'picks',
              type: _is.getType<List<int>>(),
              nullable: false,
            ),
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['device'] as _ilbloxbr.DeviceEndpoint).action(
                    session,
                    params['token'],
                    params['key'],
                    params['revision'],
                    params['request'],
                    params['move'],
                    params['picks'],
                    params['text'],
                  ),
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
