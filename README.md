<div align="center">

# NIVARA

**Personalized memory games and daily care for people living with memory loss and their families**

[Open NIVARA](https://nivara.serverpod.space/) · [Try the demo](#try-the-demo) · [Run locally](#run-locally) · [Deployment guide](nivara/WEB_DEPLOYMENT.md)

<img src="docs/screenshots/roles.png" width="23%" alt="Patient and caregiver role selection">
<img src="docs/screenshots/home.png" width="23%" alt="Lakshmi’s home screen with mood check-in and daily routine">
<img src="docs/screenshots/games.png" width="23%" alt="Library of five personalized memory games">
<img src="docs/screenshots/care.png" width="23%" alt="Caregiver dashboard with daily care, story intake and progress">

*Flutter screens shown with a fictional family.*

</div>

## From a family story to a game

> My granddaughter Meera and I planted jasmine in July 2014. Every morning, I use my green watering can to water the plants.

NIVARA lets a caregiver enter a story like this in one paragraph. The caregiver reviews the people, objects and events that NIVARA identifies, adds photos and chooses what the patient can use in games.

That one story can give the patient a photo of Meera to recognize, a gardening tool to choose and a memory to place on a timeline.

### Two ways to use NIVARA

| Patients | Caregivers |
| --- | --- |
| Create invitation codes and manage who has access | Connect to a patient using their invitation code |
| Check in with a mood and see a suggested activity | Review stories, match photos and approve memories |
| Browse memories, play games and complete routines | Schedule reminders, review alerts and follow game progress |

Patients can invite multiple caregivers with separate codes. The interface offers English, Telugu, Hindi, Tamil, Kannada, Malayalam, Marathi and Bengali.

## Try the demo

Use the fictional [Lakshmi story](Lakshmi-demo/Story.txt) and [17 sample photos](Lakshmi-photos/) to explore the full workflow.

1. **Connect two accounts.** Open [NIVARA](https://nivara.serverpod.space/) as a patient and generate a code under **My caregivers**. In a separate browser profile, sign in as a caregiver and enter the code.
2. **Add the story.** Open **Story intake** on the caregiver dashboard and paste Lakshmi’s story. Choose local English review or allow OpenRouter to process the text once.
3. **Review and save.** Check names, relationships, objects and dates. Use bulk photo upload to select the sample pictures together. Check the suggested matches before saving.
4. **Play a game.** Return to the patient account, refresh the home screen and open **Games**. Available activities depend on the approved memories.
5. **Review progress.** Finish a round and open **Progress** in the caregiver dashboard to see the result.

## Games

| Game | What the patient does |
| --- | --- |
| **Memory Match** | Flip cards to find 3, 4 or 6 pairs of familiar objects. Family portraits stay out of this game. |
| **Memory Timeline** | Arrange 2, 3 or 5 dated memories from earliest to latest. |
| **Family Member Recognition** | Identify a familiar person or relationship from an approved photograph. |
| **Match It** | Choose objects that belong to a familiar activity, such as gardening. |
| **Speak & Recall** | Answer a personal question by voice, typing or selecting an option. Voice features depend on browser support. |

## How it works

```mermaid
flowchart LR
    A[Flutter app] <--> B[Generated Dart client]
    B <-->|HTTPS| C[Serverpod API]
    C <--> D[(PostgreSQL)]
    C <-->|With consent| E[OpenRouter]
    C <--> F[Dart game engine]
```

| Code | Responsibility |
| --- | --- |
| [Flutter frontend](nivara/nivara_flutter/lib/) | Flutter widgets render the screens. Riverpod manages shared state and GoRouter handles navigation. |
| [Serverpod client](nivara/nivara_client/lib/) | Generated Dart methods send requests and return typed responses. |
| [Serverpod backend](nivara/nivara_server/lib/server.dart) | Serverpod 4.2.0 serves the web app and API, initializes email authentication and manages JWT sessions. |
| [Care and data models](nivara/nivara_server/lib/src/care/) | Endpoints check access and use the Serverpod ORM to store profiles, approved entries, JPEG photos, reminders and game results in PostgreSQL. |
| [Story processing and games](nivara/nivara_server/lib/src/ai/) | Local rules or optional AI extract details. Dart uses approved information to build rounds and evaluate answers. |

## Run locally

The Windows launcher expects Flutter, a compatible Dart SDK, Serverpod CLI 4.2.0 and a local Serverpod setup with PostgreSQL binaries in `nivara/nivara_server/.serverpod/pgsql/bin` and development credentials in `config/passwords.yaml` under the server folder. See the [local setup notes](docs/LOCAL_DEVELOPMENT.md) for prerequisites.

From the repository root in PowerShell, run

```powershell
Set-Location nivara/nivara_flutter
flutter pub get
Set-Location ../..
.\nivara\start_local.ps1
```

Open [the local Flutter app](http://localhost:8361/). The local API runs on [port 8180](http://localhost:8180/readyz).

To use Serverpod App Studio instead, run `.\nivara\start_local.ps1 -Studio` from the repository root and open `nivara/nivara_server` in App Studio.

### Tests

Run these commands from the repository root. The web integration test needs a compiled Flutter bundle.

```powershell
Set-Location nivara/nivara_flutter
flutter test
Set-Location ../nivara_server
serverpod run flutter_build
dart test test/ai test/integration/web_app_test.dart
```

## Deployment

| Service | Public URL |
| --- | --- |
| **NIVARA web application** | **[nivara.serverpod.space](https://nivara.serverpod.space/)** |
| Serverpod API health response | [nivara.api.serverpod.space](https://nivara.api.serverpod.space/) |

Serverpod Cloud serves the compiled Flutter app from `web/app`. The release build connects to the public HTTPS API. See the [deployment guide](nivara/WEB_DEPLOYMENT.md) for build checks, Cloud commands and the local Windows Argon2 workaround.

### Privacy and configuration

- Use fictional data for local testing and demonstrations.
- Local English extraction keeps story processing on the NIVARA backend. OpenRouter processing requires an explicit choice for that submission.
- Keep `OPENROUTER_API_KEY` and other private credentials on the server. Never put secrets in Flutter assets, build flags or Git.
