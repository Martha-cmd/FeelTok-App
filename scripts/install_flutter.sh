#!/usr/bin/env bash
# Installs the Flutter version in .flutter-version into ~/flutter and puts it on
# the PATH of the calling script (source this file). Used by the Netlify build
# and the Codespaces setup, which start without Flutter.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION="$(tr -d '[:space:]' < "$ROOT/.flutter-version")"
FLUTTER_HOME="${FLUTTER_HOME:-$HOME/flutter}"

if [ ! -x "$FLUTTER_HOME/bin/flutter" ]; then
  git clone --depth 1 --branch "$VERSION" \
    https://github.com/flutter/flutter.git "$FLUTTER_HOME"
fi

export PATH="$FLUTTER_HOME/bin:$PATH"
flutter config --no-analytics --enable-web >/dev/null
flutter precache --web
