# NIVARA on this Windows machine

Use the Flutter project inside the Serverpod workspace. The sibling standalone demo on port 8360 is separate. Open http://localhost:8361/ for the merged app.

From the repository root, use `./nivara/start_local.ps1 -Studio` before opening the project. This starts local PostgreSQL and Serverpod without Docker, then opens App Studio. Choose `nivara/nivara_server` in Recent Projects. Use the browser link Studio provides. Closing the project can stop the runner. Avoid starting a second frontend.

For a separate PowerShell session without Studio, run `./nivara/start_local.ps1` from the repository root. This checks both services before starting them. Open http://localhost:8361/ in one browser tab and keep the terminal open if it starts Flutter.

For a manual restart after stopping the local services, use these commands with the installed SDKs and existing local PostgreSQL data.

```powershell
$env:Path="$HOME/develop/flutter/bin;$HOME/AppData/Local/Dart/install/bin;$env:Path"
Set-Location nivara/nivara_server
./local_postgres.ps1 -Bin "$PWD/.serverpod/pgsql/bin"
serverpod runner start --no-docker
Set-Location ../nivara_flutter
flutter pub get
flutter run --no-pub -d web-server --web-hostname=localhost --web-port=8361 --dart-define=SERVER_URL=http://localhost:8180/
```

Check backend readiness at http://localhost:8180/readyz. Keep Flutter running.

Choose Patient → Sign up and verify a test email. In development the email verification code appears in the Serverpod logs. Existing accounts can use Sign in. Create or open your patient profile, then choose My caregivers → Generate code. Only share this invitation with a trusted caregiver. It grants editing access to the patient’s memories and routines and access to progress.

In another browser profile, choose Caregiver and sign up or sign in with a different email. Paste the patient invitation under Connect to a patient and select Connect. Generate a fresh invitation for each additional caregiver. Each expires after ten minutes and works once. Patients can reopen My caregivers to see connected accounts and remove individual caregivers.

## Personalized games

After approving the story, open Caregiver → Memories → Bulk upload. Select the JPEGs together from the Lakshmi-photos folder. The review screen matches object names, person names with optional relationships and event dates at the start of filenames. Check the suggestions, use the dropdowns to correct or skip files, and confirm Save. This replaces photos on selected memories and preserves existing game permissions. If a file fails, retry the remaining selections. Use Refresh game levels on a patient game screen that was open during the upload.

Use synthetic stories for local testing. Automatic extraction requires OPENROUTER_API_KEY and OPENROUTER_MODEL in the server environment and caregiver consent. Keep keys out of Flutter. Enter one paragraph in Story intake. Mention actual tools, garments, names, relationships, places and dates. Review each candidate, correct missing details, select it for approval and enable game use. Attach photos to the saved entries. Manual approved entries also work. Serverpod builds and scores rounds from the current patient's approved entries.

| Game | What to approve |
| --- | --- |
| Memory Match | 3, 4 or 6 different objects for 6, 8 or 12 cards. Use object-only photos or activity items with supported illustrations. Portrait entries and identical copies of stored portraits are excluded. Verify uploads because images are not automatically classified. |
| Memory Timeline | 2, 3 or 5 events with distinct YYYY-MM-DD dates, descriptions and photos. Patients choose the oldest first. |
| Family Member Recognition | 2, 3 or 5 portraits with distinct names and verified relationships. |
| Match It | A hobby or routine with 2 of 4, 3 of 5 or 3 of 8 objects to select. Other options come from approved activities and belongings. |
| Speak & Recall | Five levels cover named pictures, object locations, people and event places, familiar names and places, and daily activities. |

In Speak & Recall, tap Listen or Speak in a supported browser. Stop and review the transcript before sending. Browser speech services use English (India) and may process questions or audio online. Native builds currently use typed and selectable responses. The separate voice assistant remains simulated.

Reveal & Remember appears only in historical progress. Existing synthetic profiles are preserved. If an older demo lacks activities, add interests and routine items in the book.
