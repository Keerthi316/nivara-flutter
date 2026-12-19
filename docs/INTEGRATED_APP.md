# NIVARA on this Windows machine

Use the Flutter project inside the Serverpod workspace. The sibling standalone demo on port 8360 is separate. Open http://localhost:8361/ for the merged app.

To restart from the repository root after stopping the local services, run these PowerShell commands with the installed SDKs and existing local PostgreSQL data.

```powershell
$env:Path="$HOME/develop/flutter/bin;$HOME/AppData/Local/Dart/install/bin;$env:Path"
Set-Location nivara/nivara_server
./local_postgres.ps1 -Bin "$PWD/.serverpod/pgsql/bin"
serverpod runner start --no-docker
Set-Location ../nivara_flutter
flutter pub get
flutter run -d chrome --web-hostname=localhost --web-port=8361 --dart-define=SERVER_URL=http://localhost:8180/
```

Check backend readiness at http://localhost:8180/readyz. Keep Flutter running.

Choose Patient → Sign up and verify a test email. In development the email verification code appears in the Serverpod logs. Existing accounts can use Sign in. Create or open your patient profile, then choose My caregivers → Generate code. Only share this invitation with a trusted caregiver. It grants editing access to the patient’s memories and routines and access to progress.

In another browser profile, choose Caregiver and sign up or sign in with a different email. Paste the patient invitation under Connect to a patient and select Connect. Generate a fresh invitation for each additional caregiver. Each expires after ten minutes and works once. Patients can reopen My caregivers to see connected accounts and remove individual caregivers.

Use synthetic stories for local testing. Automatic extraction requires OPENROUTER_API_KEY and OPENROUTER_MODEL in the server environment and caregiver consent. Keep keys out of Flutter. Review extracted details and approve game use before playing. Voice input is simulated.
