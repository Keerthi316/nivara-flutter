# Local API contract — pending team review

The active game catalog has 17 levels. The retired reveal identifier remains valid only for historical scores. Send flip with one card index for Memory Match. A mismatch remains visible until hide. A hint shows the board until begin. Matched cards remain visible. Empty strings represent face-down cards. Visible pairs and timeline choices are JSON strings with name and photo fields. Object illustrations use icon when photo is null. Events include date and detail. Send answer with ordered indices for timeline, an unordered set of indices for scene, or one index for family. Recall accepts one choice index or reviewed text.

Generated with Serverpod 4.2.0. Member 3 owns transport and storage, Member 1 owns AI and game rules, Member 2 owns patient navigation. The following signatures come from nivara_client/lib/src/protocol/client.dart.

## Generated calls

### client.care
~~~dart
Future<CareProfile> seedDemo()
Future<String> identity()
Future<List<CareProfile>> patients()
Future<CareProfile> saveProfile( int? id, String name, String preferred, String language, String timezone, )
Future<List<CareGrant>> team(int id)
Future<void> grant( int id, String user, String? role, )
Future<List<BookEntry>> book(int id)
Future<BookEntry> save( BookEntry value, int version, )
Future<void> photo( int patient, int id, String extension, ByteData? bytes, )
Future<ByteData?> image( int patient, int id, )
Future<StoryDraft> extract( int patient, String paragraph, String transcript, bool consent, )
Future<void> approve( int patient, String key, List<Decision> decisions, )
Future<String> issue(int id)
Future<List<DeviceInfo>> devices(int id)
Future<void> revoke( int id, int deviceId, )
Future<List<CareNotice>> notices(int id)
Future<void> remind( int id, String title, DateTime at, )
Future<void> resolve( int patient, int id, )
Future<List<CareScore>> progress( int id, DateTime since, DateTime until, )
~~~
### client.device
~~~dart
Future<ByteData> tune( String token, int id, )
Future<String> pair(String code)
Future<CareProfile> profile(String token)
Future<void> help(String token)
Future<List<CareNotice>> reminders(String token)
Future<void> respond( String token, int id, bool done, )
Future<ByteData> photo( String token, int id, )
Future<List<Difficulty>> library(String token)
Future<Difficulty?> recommend( String token, String mood, bool simple, String? favourite, )
Future<PlayView> start( String token, String game, int level, String language, )
Future<PlayView> action( String token, String key, int revision, String request, String move, List<int> picks, String text, )
~~~
### client.emailIdp
~~~dart
Future<UuidValue> startOtpLogin({required String email})
Future<EmailAccountOtpVerificationResult> verifyOtpLoginCode({ required UuidValue otpLoginRequestId, required String verificationCode, })
Future<AuthSuccess> finishOtpLogin({ required String otpLoginToken, })
Future<AuthSuccess> finishOtpRegistration({ required String otpLoginToken, String? password, })
Future<AuthSuccess> login({ required String email, required String password, })
Future<UuidValue> startRegistration({required String email})
Future<String> verifyRegistrationCode({ required UuidValue accountRequestId, required String verificationCode, })
Future<AuthSuccess> finishRegistration({ required String registrationToken, required String password, })
Future<UuidValue> startPasswordReset({required String email})
Future<String> verifyPasswordResetCode({ required UuidValue passwordResetRequestId, required String verificationCode, })
Future<void> finishPasswordReset({ required String finishPasswordResetToken, required String newPassword, })
Future<bool> hasAccount()
~~~
### client.jwtRefresh
~~~dart
Future<AuthSuccess> refreshAccessToken({String? refreshToken})
~~~

## Authorization and recovery

All care calls require a Serverpod email session. The JWT refresh manager uses secure storage. identity returns the caller account ID. patients uses grants. Creating a profile gives the caller OWNER. Reading the book, images, notices, devices, team and progress requires VIEWER or higher. Editing, issuing or revoking devices, approval and resolving help require EDITOR or OWNER. Only OWNER can change grants. The last owner cannot be removed. Enter an existing account ID to add a caregiver. Account existence is not yet checked against the identity directory.

Member 2 should use DeviceRepository in features/caregiver/device_repository.dart. Only pair accepts an unpaired code. Each code expires after ten minutes, is replaced under a row lock and yields a separate 30-day token. Both use hashed storage. All device methods derive the patient from the token. The local limiter allows 30 pairing attempts per minute per server process. Revocation or expiry requires pairing again. Forget removes only the local token. Do not cache private media across sessions.

CareError codes include unauthenticated, denied, lastOwner, validation, stale, staleOrInvalid, expired, invalidPhoto, tooLarge, duplicate, unavailable, missing, invalidCode, rateLimited and albumChanged. Serverpod can independently reject missing authentication. Refresh stale data, discard expired drafts and re-pair revoked devices. Retry connectivity failures only after checking whether a mutation succeeded. A successful retry is guaranteed only for identical in-memory game requests while the session remains available.

## Memory and play

BookEntry kinds are person, place, object, event, interest and routine. Save takes the current CareProfile.version. Archive retains the row. Links are checked against active entries for this patient. Photo bytes are private database rows. Pass a jpg/jpeg suffix and ByteData or null for removal. The server checks JPEG decoding, 1024 pixels per side and 1 MiB. Extract passes only the paragraph and edited transcript to a configured provider after explicit consent. Missing consent or provider returns no candidates with a manual review status. No photo goes to extraction. A draft lasts 15 minutes in process memory. Approve receives only selected indices with full corrected fields and items and separate game inclusion flags. The transaction checks owner, patient, version and duplicate names. Upload photos separately after approval.

Device game codes are pairs, timeline, family, scene and recall. Pass the game and level from library. Disabled levels have a reason. A PlayView has an opaque key and revision. Send a stable request ID on retries. Actions are flip, begin, answer, hide, hint, skip, pause, resume, refresh, finish and abandon. For answers use zero-based choice positions or reviewed text for recall. A refresh returns the current view. Pass numeric media IDs to photo and the numeric suffix of tune handles to tune for demo signed 16-bit little endian mono PCM at 16 kHz. Active rounds live in one server process and expire after 12 hours. Closed results use a unique round key. Progress uses UTC [since, until). No clinical interpretation or reaction time inferred.

CareNotice supports one-time reminders and help. Device responses are done or skipped. Caregiver resolution is idempotent. In-app refresh runs every 30 seconds while the dashboard is active. Native notifications and recurring schedules remain unverified.

