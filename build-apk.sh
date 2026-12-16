#!/usr/bin/env bash
# Builds app/build/outputs/apk/release/app-release.apk on Linux or macOS with Java 17+ and Gradle 8.7+.
set -euo pipefail
cd "$(dirname "$0")"
SDK="${ANDROID_HOME:-$HOME/android-sdk}"
if [ ! -x "$SDK/cmdline-tools/latest/bin/sdkmanager" ]; then
  mkdir -p "$SDK/cmdline-tools" && cd "$SDK/cmdline-tools"
  OS=linux; [ "$(uname)" = Darwin ] && OS=mac
  curl -fsSLo tools.zip "https://dl.google.com/android/repository/commandlinetools-${OS}-11076708_latest.zip"
  unzip -q tools.zip && mv cmdline-tools latest && rm tools.zip
  cd - >/dev/null
fi
yes | "$SDK/cmdline-tools/latest/bin/sdkmanager" --sdk_root="$SDK" --licenses >/dev/null
"$SDK/cmdline-tools/latest/bin/sdkmanager" --sdk_root="$SDK" "platforms;android-35" "build-tools;35.0.0" "platform-tools" >/dev/null
echo "sdk.dir=$SDK" > local.properties
gradle assembleRelease
echo "APK: $(pwd)/app/build/outputs/apk/release/app-release.apk"
