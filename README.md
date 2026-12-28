# Blazing Hosting

A cross-platform Flutter app prototype for managing Minecraft Java and Bedrock
servers through a Pterodactyl-powered hosting service. It includes a mobile
dashboard, server list, admin overview, account settings, and interactive demo
server actions.

## Run

Install the Flutter SDK, then run:

```sh
flutter pub get
flutter run
```

## Android APK

Pushing to `main` or manually running the **Build Android APK** workflow builds a
release APK. Download `BlazingHosting-Android-APK` from the workflow run's
Artifacts section.

## Current scope

The app currently uses in-memory demo data. Start/stop actions and server
creation only change the current app session; they do not create or control
real servers. Admin sign-in, user management, billing/free-tier policies, and
server provisioning need a backend and a configured Pterodactyl panel.

Do not embed a Pterodactyl application API key in the mobile app. A production
integration should authenticate users through a backend service, enforce admin
roles there, and have that service call Pterodactyl's API. The panel URL and
API credentials should be configured and stored server-side.
