# My App (AltStore-ready)

Flutter iOS app configured for sideloading via AltStore.

- **Bundle ID:** `com.dabelstech.myapp`
- **AltStore source:** `https://dabelstech-creator.github.io/myapp-altstore/apps.json`
- **Install page:** `https://dabelstech-creator.github.io/myapp-altstore/`

## Build the unsigned IPA (macOS / GitHub Actions)

Run the **Build AltStore IPA** workflow (Actions tab) on a macOS runner, or locally on a Mac:

```bash
bash altstore/build.sh 1.0.0 1
```

The workflow builds `--no-codesign`, packages an unsigned IPA, publishes it to the `altstore` release, and updates `docs/apps.json` with the real size/SHA-256.

## Install with AltStore

1. Install AltStore Classic via AltServer (Apple ID required).
2. In AltStore: Sources → + → `https://dabelstech-creator.github.io/myapp-altstore/apps.json`
3. Install "My App" (AltStore re-signs with your Apple ID).
4. Free Apple IDs expire after 7 days — use Refresh All before expiry.
