#!/usr/bin/env bash
set -euo pipefail

# Install Flutter in the Vercel build environment, then compile the web app.
FLUTTER_DIR="/tmp/flutter-sdk"
if [ ! -x "$FLUTTER_DIR/bin/flutter" ]; then
  git clone --depth 1 --branch stable https://github.com/flutter/flutter.git "$FLUTTER_DIR"
fi

export PATH="$FLUTTER_DIR/bin:$PATH"
flutter --version
flutter pub get
flutter build web --release --base-href /
