#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

copy_if_missing() {
  local example="$1"
  local target="$2"

  if [ -f "$target" ]; then
    echo "✓ $target already exists"
  elif [ -f "$example" ]; then
    cp "$example" "$target"
    echo "→ Created $target from example"
  else
    echo "✗ Missing example file: $example"
    exit 1
  fi
}

copy_if_missing "$ROOT/lib/firebase_options.example.dart" "$ROOT/lib/firebase_options.dart"
copy_if_missing "$ROOT/android/app/google-services.json.example" "$ROOT/android/app/google-services.json"
copy_if_missing "$ROOT/ios/Runner/GoogleService-Info.plist.example" "$ROOT/ios/Runner/GoogleService-Info.plist"

echo ""
echo "Firebase config files are ready."
echo "For production, run: dart pub global activate flutterfire_cli && flutterfire configure"
