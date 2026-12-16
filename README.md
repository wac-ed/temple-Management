# Temple Counter — Android app

Reception counter for booking poojas and taking donations, with Malayalam receipts.
Works fully offline. Records are kept on the tablet; use **Reports → Backup** daily.

## Build the APK (pick one)

**GitHub (no software to install):** create a new private repository on github.com,
upload everything in this folder (including the hidden `.github` folder), then open the
**Actions** tab → *Build APK* → the finished run → download **TempleCounter-apk**.

**A computer with Java 17+ and Gradle:** run `./build-apk.sh` in this folder. It downloads
the Android SDK the first time, then builds `app/build/outputs/apk/release/app-release.apk`.

**Android Studio:** File → Open → this folder, wait for it to finish syncing, then in the
Gradle panel run *app → Tasks → build → assembleRelease*.

## Install on the tablet
1. Copy `app-release.apk` to the tablet (WhatsApp to yourself, Drive or USB) and open it.
2. Allow "Install unknown apps" for the app you opened it from, when Android asks.
3. Install **RawBT** from the Play Store and pair the thermal printer in it once.
   Print buttons in the app send receipts straight to RawBT.

## Signing key (keep safe)
The app is signed with `temple-counter.keystore`, which is **not** in this repository.
GitHub reads it from the repository secrets `KEYSTORE_BASE64`, `TC_STORE_PASS` and `TC_KEY_PASS`.
Keep your own copy of the key file and password somewhere safe: every future update must be
signed with the same key, or the tablet will refuse to update without uninstalling
(which deletes the records — back up first). To build on your own computer, put the key file
in this folder and set `TC_STORE_PASS` and `TC_KEY_PASS` before running `./build-apk.sh`.

## Where things are
- `app/src/main/assets/www/index.html` — the whole app (screens, receipts, reports)
- `app/src/main/java/.../MainActivity.java` — WebView, printing hand-off to RawBT, saving to Downloads
