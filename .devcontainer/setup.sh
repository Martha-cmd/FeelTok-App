#!/usr/bin/env bash
# Runs once when the Codespace is created: installs Flutter and the packages.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

sudo apt-get update
sudo apt-get install -y --no-install-recommends unzip xz-utils zip

source scripts/install_flutter.sh
flutter pub get
