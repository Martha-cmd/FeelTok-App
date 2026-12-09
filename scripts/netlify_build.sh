#!/usr/bin/env bash
# Builds the web app on Netlify. Set SUPABASE_URL and SUPABASE_ANON_KEY (and
# optionally MOCK_BACKEND) as environment variables in the Netlify site settings.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

if [ -z "${SUPABASE_URL:-}" ] || [ -z "${SUPABASE_ANON_KEY:-}" ]; then
  echo "Set SUPABASE_URL and SUPABASE_ANON_KEY in the Netlify environment variables." >&2
  exit 1
fi

source scripts/install_flutter.sh

flutter pub get
flutter build web --release \
  --dart-define=SUPABASE_URL="$SUPABASE_URL" \
  --dart-define=SUPABASE_ANON_KEY="$SUPABASE_ANON_KEY" \
  --dart-define=MOCK_BACKEND="${MOCK_BACKEND:-false}"
