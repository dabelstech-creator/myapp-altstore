# My App (AltStore-ready)

Flutter iOS app configured for sideloading via AltStore.

- **Bundle ID:** `com.dabelstech.myapp`
- **AltStore source:** `https://dabelstech-creator.github.io/myapp-altstore/apps.json`
- **Install page:** `https://dabelstech-creator.github.io/myapp-altstore/`
- **One-tap AltStore link:** `altstore://source?url=https%3A%2F%2Fdabelstech-creator.github.io%2Fmyapp-altstore%2Fapps.json`

## Build the unsigned IPA (macOS / GitHub Actions)

Run the **Build AltStore IPA** workflow (Actions → Build AltStore IPA → Run workflow) on a macOS runner, or locally on a Mac with Xcode, Flutter, `zip`, and `python3`:

```bash
bash altstore/build.sh 1.0.0 1
```

The workflow builds `--no-codesign`, packages an unsigned IPA, publishes it to the `altstore` release, and updates `docs/apps.json` with the real size/SHA-256. It runs automatically on pushes to `main` that touch the Flutter/iOS source.

## Install with AltStore (iPhone / iPad)

1. Install AltStore Classic on your iPhone using AltServer (Windows or macOS) and your Apple ID.
2. On your iPhone, open the [install page](https://dabelstech-creator.github.io/myapp-altstore/) and tap **Add Source to AltStore**, or in AltStore go to **Sources → +** and enter `https://dabelstech-creator.github.io/myapp-altstore/apps.json`.
3. Open the new source, tap **My App → Install**, and sign in with your Apple ID when prompted.
4. Free Apple IDs expire after 7 days — reopen AltStore and tap **Refresh All** to keep the app usable.
