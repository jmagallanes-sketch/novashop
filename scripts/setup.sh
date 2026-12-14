#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
if ! command -v flutter >/dev/null; then
  if [[ ! -x "$HOME/flutter/bin/flutter" ]]; then
    git clone --depth 1 --branch stable https://github.com/flutter/flutter.git "$HOME/flutter"
  fi
  export PATH="$HOME/flutter/bin:$PATH"
fi
flutter --version
if [[ ! -d android || ! -d web ]]; then
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  flutter create --no-pub --platforms=android,web --project-name novashop "$tmp/novashop"
  for dir in android web; do
    if [[ ! -d "$dir" ]]; then
      cp -R "$tmp/novashop/$dir" .
    fi
  done
fi
manifest=android/app/src/main/AndroidManifest.xml
if [[ -f "$manifest" ]] && ! grep -q 'android.permission.INTERNET' "$manifest"; then
  sed -i '/<application/i\    <uses-permission android:name="android.permission.INTERNET" />' "$manifest"
fi
flutter pub get
flutter analyze
flutter test
