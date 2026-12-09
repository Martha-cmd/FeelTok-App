#!/usr/bin/env bash
# Runs the app in the browser using environment variables instead of a .env
# file. In a Codespace they come from the repository's Codespaces secrets.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

if [ -z "${SUPABASE_URL:-}" ] || [ -z "${SUPABASE_ANON_KEY:-}" ]; then
  echo "SUPABASE_URL and SUPABASE_ANON_KEY are not set." >&2
  echo "Add them as Codespaces secrets, or export them in this terminal." >&2
  exit 1
fi

# FLUTTER_TARGET=lib/main_admin.dart runs the Super Admin panel instead.
flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080 \
  --target="${FLUTTER_TARGET:-lib/main.dart}" \
  --dart-define=SUPABASE_URL="$SUPABASE_URL" \
  --dart-define=SUPABASE_ANON_KEY="$SUPABASE_ANON_KEY" \
  --dart-define=MOCK_BACKEND="${MOCK_BACKEND:-false}"
