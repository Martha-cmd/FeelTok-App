#!/usr/bin/env bash
# Builds the web app on Netlify. Set SUPABASE_URL and SUPABASE_ANON_KEY (and
# optionally MOCK_BACKEND and FLUTTER_TARGET) as environment variables in the
# Netlify site settings.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

if [ -z "${SUPABASE_URL:-}" ] || [ -z "${SUPABASE_ANON_KEY:-}" ]; then
  echo "Set SUPABASE_URL and SUPABASE_ANON_KEY in the Netlify environment variables." >&2
  exit 1
fi

source scripts/install_flutter.sh

flutter pub get
# FLUTTER_TARGET picks the app: lib/main.dart (the default) or, on the admin
# site, lib/main_admin.dart.
flutter build web --release \
  --target="${FLUTTER_TARGET:-lib/main.dart}" \
  --dart-define=SUPABASE_URL="$SUPABASE_URL" \
  --dart-define=SUPABASE_ANON_KEY="$SUPABASE_ANON_KEY" \
  --dart-define=MOCK_BACKEND="${MOCK_BACKEND:-false}"
