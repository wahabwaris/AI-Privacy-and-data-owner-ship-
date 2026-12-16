# Privacy Guard – AI, Privacy and Data Ownership

An interactive demo app for the **Group F** presentation at **Superior University, Pasrur Campus** (Session 2024–2026, supervisor Professor Wahab Waris, SE).

**Research question:** What happens to personal data when people use AI-powered platforms, and how can organisations protect privacy and build public trust?

The app runs on Android (APK) and in the browser (Flutter web). It works fully offline, requests no permissions and stores nothing. Every name, number and message in it is a made-up example for teaching.

## Modules

The app opens on a splash page (title, university, supervisor) with a **Next** button that leads to the home screen. Inside each module, a **Next** bar at the bottom moves to the following module.

| # | Module | What it shows |
|---|--------|---------------|
| 1 | **Data Journey** | The 6 stages personal data goes through: Collect → Store → Analyse → Use → Share → Keep/Delete |
| 2 | **Permission Trap** | A fake "free torch" app asks for contacts, location, microphone, gallery and SMS, while a risk meter rises |
| 3 | **What AI Knows** | Everyday activities turn into an AI-generated profile and targeted ads ("inferred data") |
| 4 | **Scam Simulator** | Fake wallet OTP SMS, "parcel stuck" call, deepfake voice, fake job offer, each with its red flags |
| 5 | **Build Trust** | Switch on the 5 T's in a local shop and watch customer trust change |
| 6 | **Privacy Quiz** | 8 questions for the audience |

The layout adapts to phones, tablets and laptops/projectors.

## Run

```bash
flutter pub get
flutter run                 # phone or emulator
flutter run -d chrome       # browser
```

## Build

```bash
flutter build apk --release   # build/app/outputs/flutter-apk/app-release.apk
flutter build web --release   # build/web
```

## Deploy on Vercel

Vercel cannot build Flutter, so the built website is kept in `public/` and `vercel.json` tells Vercel to serve it as-is (no build step).

After changing the app:

```powershell
./deploy_web.ps1      # flutter build web + copy to public/
git add -A; git commit -m "Update web build"; git push
```

Vercel redeploys automatically on every push to `main`.

## Project structure

```
lib/
  main.dart            Home screen
  modules.dart         List of the 6 modules
  theme.dart           Colours, theme, InfoBox, Meter
  widgets.dart         ModuleScaffold (responsive page frame), Panel
  screens/             splash.dart, about.dart and one file per module
assets/icon/           App icon
```
