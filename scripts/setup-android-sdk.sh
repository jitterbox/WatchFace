#!/usr/bin/env bash
# Install Android SDK command-line tools and required packages for building the watch face.
# Run after install-ubuntu-deps.sh (no sudo). Sets ANDROID_HOME and installs:
#   platform-tools (adb), build-tools;35.0.0, platforms;android-35

set -e

ANDROID_HOME="${ANDROID_HOME:-$HOME/Android/Sdk}"
CMDLINE_TOOLS_URL="https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip"
CMDLINE_DIR="$ANDROID_HOME/cmdline-tools"
LATEST_DIR="$CMDLINE_DIR/latest"

if ! command -v java &>/dev/null; then
  echo "Java not found. Run first: sudo ./scripts/install-ubuntu-deps.sh"
  exit 1
fi

mkdir -p "$ANDROID_HOME"
if [ ! -d "$LATEST_DIR/bin" ]; then
  # Remove partial install from a previous failed run
  [ -d "$CMDLINE_DIR" ] && rm -rf "$CMDLINE_DIR"
  echo "Downloading Android command-line tools..."
  TMP_ZIP=$(mktemp -t cmdlinetools.zip.XXXXXX)
  TMP_DIR=$(mktemp -d -t cmdlinetools.XXXXXX)
  curl -sL "$CMDLINE_TOOLS_URL" -o "$TMP_ZIP"
  unzip -q -o "$TMP_ZIP" -d "$TMP_DIR"
  rm -f "$TMP_ZIP"
  # Zip contains top-level "cmdline-tools/"; sdkmanager expects cmdline-tools/latest/
  mkdir -p "$CMDLINE_DIR"
  mv "$TMP_DIR/cmdline-tools" "$LATEST_DIR"
  rm -rf "$TMP_DIR"
  echo "Command-line tools installed at $LATEST_DIR"
fi

export PATH="$LATEST_DIR/bin:$ANDROID_HOME/platform-tools:$PATH"

echo "Installing platform-tools, build-tools;35.0.0, platforms;android-35..."
yes | sdkmanager --sdk_root="$ANDROID_HOME" \
  "platform-tools" \
  "build-tools;35.0.0" \
  "platforms;android-35" \
  --verbose 2>/dev/null || yes | sdkmanager --sdk_root="$ANDROID_HOME" \
  "platform-tools" \
  "build-tools;35.0.0" \
  "platforms;android-35"

# Write local.properties so Gradle finds the SDK (path relative to project root)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
if [ -f "$PROJECT_ROOT/settings.gradle.kts" ]; then
  echo "sdk.dir=$ANDROID_HOME" > "$PROJECT_ROOT/local.properties"
  echo "Wrote $PROJECT_ROOT/local.properties (sdk.dir=$ANDROID_HOME)"
fi

echo ""
echo "Android SDK ready at $ANDROID_HOME"
echo "Add to your shell profile (~/.zshrc for zsh, or ~/.bashrc) for adb and sdkmanager:"
echo "  export ANDROID_HOME=\"$ANDROID_HOME\""
echo "  export PATH=\"\$PATH:\$ANDROID_HOME/cmdline-tools/latest/bin:\$ANDROID_HOME/platform-tools\""
