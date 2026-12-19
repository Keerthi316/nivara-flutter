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
import 'dart:typed_data' as _idt;
import 'package:http/http.dart' as _i85jenna;
import 'package:nivara_client/src/protocol/care/book_entry.dart' as _i1ejqh37;
import 'package:nivara_client/src/protocol/care/care_grant.dart' as _iyt3xhh8;
import 'package:nivara_client/src/protocol/care/care_notice.dart' as _imgcyewj;
import 'package:nivara_client/src/protocol/care/care_profile.dart' as _i4nf76x3;
import 'package:nivara_client/src/protocol/care/care_score.dart' as _il57p521;
import 'package:nivara_client/src/protocol/care/decision.dart' as _i1owtloq;
import 'package:nivara_client/src/protocol/care/device_info.dart' as _ixi8zk85;
import 'package:nivara_client/src/protocol/care/difficulty.dart' as _i7pldxby;
import 'package:nivara_client/src/protocol/care/patient_memory.dart'
    as _ibdys975;
import 'package:nivara_client/src/protocol/care/play_view.dart' as _izd7mdh9;
import 'package:nivara_client/src/protocol/care/story_draft.dart' as _i1gh5o6i;
import 'package:nivara_client/src/protocol/greetings/greeting.dart'
    as _izk1oldk;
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

/// {@category Endpoint}
class EndpointCare extends _isc.EndpointRef {
  EndpointCare(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'care';

  _ida.Future<List<_i4nf76x3.CareProfile>> ownedProfiles() =>
      caller.callServerEndpoint<List<_i4nf76x3.CareProfile>>(
        'care',
        'ownedProfiles',
        {},
      );

  _ida.Future<String> inviteCaregiver(int id) =>
      caller.callServerEndpoint<String>(
        'care',
        'inviteCaregiver',
        {'id': id},
      );

  _ida.Future<_i4nf76x3.CareProfile> joinPatient(String code) =>
      caller.callServerEndpoint<_i4nf76x3.CareProfile>(
        'care',
        'joinPatient',
        {'code': code},
      );

  _ida.Future<_i4nf76x3.CareProfile> seedDemo() =>
      caller.callServerEndpoint<_i4nf76x3.CareProfile>(
        'care',
        'seedDemo',
        {},
      );

  _ida.Future<String> identity() => caller.callServerEndpoint<String>(
    'care',
    'identity',
    {},
  );

  _ida.Future<List<_i4nf76x3.CareProfile>> patients() =>
      caller.callServerEndpoint<List<_i4nf76x3.CareProfile>>(
        'care',
        'patients',
        {},
      );

  _ida.Future<_i4nf76x3.CareProfile> saveProfile(
    int? id,
    String name,
    String preferred,
    String language,
    String timezone,
  ) => caller.callServerEndpoint<_i4nf76x3.CareProfile>(
    'care',
    'saveProfile',
    {
      'id': id,
      'name': name,
      'preferred': preferred,
      'language': language,
      'timezone': timezone,
    },
  );

  _ida.Future<List<_iyt3xhh8.CareGrant>> team(int id) =>
      caller.callServerEndpoint<List<_iyt3xhh8.CareGrant>>(
        'care',
        'team',
        {'id': id},
      );

  _ida.Future<void> grant(
    int id,
    String user,
    String? role,
  ) => caller.callServerEndpoint<void>(
    'care',
    'grant',
    {
      'id': id,
      'user': user,
      'role': role,
    },
  );

  _ida.Future<List<_i1ejqh37.BookEntry>> book(int id) =>
      caller.callServerEndpoint<List<_i1ejqh37.BookEntry>>(
        'care',
        'book',
        {'id': id},
      );

  _ida.Future<_i1ejqh37.BookEntry> save(
    _i1ejqh37.BookEntry value,
    int version,
  ) => caller.callServerEndpoint<_i1ejqh37.BookEntry>(
    'care',
    'save',
    {
      'value': value,
      'version': version,
    },
  );

  _ida.Future<void> photo(
    int patient,
    int id,
    String extension,
    _idt.ByteData? bytes,
  ) => caller.callServerEndpoint<void>(
    'care',
    'photo',
    {
      'patient': patient,
      'id': id,
      'extension': extension,
      'bytes': bytes,
    },
  );

  _ida.Future<_idt.ByteData?> image(
    int patient,
    int id,
  ) => caller.callServerEndpoint<_idt.ByteData?>(
    'care',
    'image',
    {
      'patient': patient,
      'id': id,
    },
  );

  _ida.Future<_i1gh5o6i.StoryDraft> extract(
    int patient,
    String paragraph,
    String transcript,
    bool consent,
  ) => caller.callServerEndpoint<_i1gh5o6i.StoryDraft>(
    'care',
    'extract',
    {
      'patient': patient,
      'paragraph': paragraph,
      'transcript': transcript,
      'consent': consent,
    },
  );

  _ida.Future<void> approve(
    int patient,
    String key,
    List<_i1owtloq.Decision> decisions,
  ) => caller.callServerEndpoint<void>(
    'care',
    'approve',
    {
      'patient': patient,
      'key': key,
      'decisions': decisions,
    },
  );

  _ida.Future<String> issue(int id) => caller.callServerEndpoint<String>(
    'care',
    'issue',
    {'id': id},
  );

  _ida.Future<List<_ixi8zk85.DeviceInfo>> devices(int id) =>
      caller.callServerEndpoint<List<_ixi8zk85.DeviceInfo>>(
        'care',
        'devices',
        {'id': id},
      );

  _ida.Future<void> revoke(
    int id,
    int deviceId,
  ) => caller.callServerEndpoint<void>(
    'care',
    'revoke',
    {
      'id': id,
      'deviceId': deviceId,
    },
  );

  _ida.Future<List<_imgcyewj.CareNotice>> notices(int id) =>
      caller.callServerEndpoint<List<_imgcyewj.CareNotice>>(
        'care',
        'notices',
        {'id': id},
      );

  _ida.Future<void> remind(
    int id,
    String title,
    DateTime at,
  ) => caller.callServerEndpoint<void>(
    'care',
    'remind',
    {
      'id': id,
      'title': title,
      'at': at,
    },
  );

  _ida.Future<void> resolve(
    int patient,
    int id,
  ) => caller.callServerEndpoint<void>(
    'care',
    'resolve',
    {
      'patient': patient,
      'id': id,
    },
  );

  _ida.Future<List<_il57p521.CareScore>> progress(
    int id,
    DateTime since,
    DateTime until,
  ) => caller.callServerEndpoint<List<_il57p521.CareScore>>(
    'care',
    'progress',
    {
      'id': id,
      'since': since,
      'until': until,
    },
  );
}

/// {@category Endpoint}
class EndpointCompanion extends _isc.EndpointRef {
  EndpointCompanion(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'companion';

  _ida.Future<List<_ibdys975.PatientMemory>> album(String token) =>
      caller.callServerEndpoint<List<_ibdys975.PatientMemory>>(
        'companion',
        'album',
        {'token': token},
      );

  _ida.Future<List<_imgcyewj.CareNotice>> routine(String token) =>
      caller.callServerEndpoint<List<_imgcyewj.CareNotice>>(
        'companion',
        'routine',
        {'token': token},
      );

  _ida.Future<void> schedule(
    int patient,
    int? id,
    String title,
    String category,
    String recurrence,
    DateTime at,
  ) => caller.callServerEndpoint<void>(
    'companion',
    'schedule',
    {
      'patient': patient,
      'id': id,
      'title': title,
      'category': category,
      'recurrence': recurrence,
      'at': at,
    },
  );

  _ida.Future<void> removeReminder(
    int patient,
    int id,
  ) => caller.callServerEndpoint<void>(
    'companion',
    'removeReminder',
    {
      'patient': patient,
      'id': id,
    },
  );

  _ida.Future<void> complete(
    int patient,
    String? token,
    int id,
    String day,
    bool done,
  ) => caller.callServerEndpoint<void>(
    'companion',
    'complete',
    {
      'patient': patient,
      'token': token,
      'id': id,
      'day': day,
      'done': done,
    },
  );

  _ida.Future<void> alertState(
    int patient,
    int id,
    String status,
  ) => caller.callServerEndpoint<void>(
    'companion',
    'alertState',
    {
      'patient': patient,
      'id': id,
      'status': status,
    },
  );

  _ida.Future<String> ask(
    int patient,
    String? token,
    String question,
  ) => caller.callServerEndpoint<String>(
    'companion',
    'ask',
    {
      'patient': patient,
      'token': token,
      'question': question,
    },
  );
}

/// {@category Endpoint}
class EndpointDevice extends _isc.EndpointRef {
  EndpointDevice(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'device';

  _ida.Future<_idt.ByteData> tune(
    String token,
    int id,
  ) => caller.callServerEndpoint<_idt.ByteData>(
    'device',
    'tune',
    {
      'token': token,
      'id': id,
    },
  );

  _ida.Future<String> pair(String code) => caller.callServerEndpoint<String>(
    'device',
    'pair',
    {'code': code},
  );

  _ida.Future<_i4nf76x3.CareProfile> profile(String token) =>
      caller.callServerEndpoint<_i4nf76x3.CareProfile>(
        'device',
        'profile',
        {'token': token},
      );

  _ida.Future<void> help(String token) => caller.callServerEndpoint<void>(
    'device',
    'help',
    {'token': token},
  );

  _ida.Future<List<_imgcyewj.CareNotice>> reminders(String token) =>
      caller.callServerEndpoint<List<_imgcyewj.CareNotice>>(
        'device',
        'reminders',
        {'token': token},
      );

  _ida.Future<void> respond(
    String token,
    int id,
    bool done,
  ) => caller.callServerEndpoint<void>(
    'device',
    'respond',
    {
      'token': token,
      'id': id,
      'done': done,
    },
  );

  _ida.Future<_idt.ByteData> photo(
    String token,
    int id,
  ) => caller.callServerEndpoint<_idt.ByteData>(
    'device',
    'photo',
    {
      'token': token,
      'id': id,
    },
  );

  _ida.Future<List<_i7pldxby.Difficulty>> library(String token) =>
      caller.callServerEndpoint<List<_i7pldxby.Difficulty>>(
        'device',
        'library',
        {'token': token},
      );

  _ida.Future<_i7pldxby.Difficulty?> recommend(
    String token,
    String mood,
    bool simple,
    String? favourite,
  ) => caller.callServerEndpoint<_i7pldxby.Difficulty?>(
    'device',
    'recommend',
    {
      'token': token,
      'mood': mood,
      'simple': simple,
      'favourite': favourite,
    },
  );

  _ida.Future<_izd7mdh9.PlayView> start(
    String token,
    String game,
    int level,
    String language,
  ) => caller.callServerEndpoint<_izd7mdh9.PlayView>(
    'device',
    'start',
    {
      'token': token,
      'game': game,
      'level': level,
      'language': language,
    },
  );

  _ida.Future<_izd7mdh9.PlayView> action(
    String token,
    String key,
    int revision,
    String request,
    String move,
    List<int> picks,
    String text,
  ) => caller.callServerEndpoint<_izd7mdh9.PlayView>(
    'device',
    'action',
    {
      'token': token,
      'key': key,
      'revision': revision,
      'request': request,
      'move': move,
      'picks': picks,
      'text': text,
    },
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
  _ida.Future<_izk1oldk.Greeting> hello(String name) =>
      caller.callServerEndpoint<_izk1oldk.Greeting>(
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

  late final EndpointCare care = EndpointCare(this);

  late final EndpointCompanion companion = EndpointCompanion(this);

  late final EndpointDevice device = EndpointDevice(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'care': care,
    'companion': companion,
    'device': device,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
