#!/usr/bin/env bash
# Run the Google WFF validator (same checks as Android Studio's WFF validation)
# against this project's watchface.xml. Uses format version 4.
# Requires: Java, optional: git (to build validator if jar missing)

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
WATCHFACE_XML="$PROJECT_ROOT/app/src/main/res/raw/watchface.xml"
CACHE_DIR="${WFF_VALIDATOR_CACHE:-$PROJECT_ROOT/.cache}"
VALIDATOR_JAR="$CACHE_DIR/wff-validator.jar"
WFF_VERSION=4

if [ ! -f "$WATCHFACE_XML" ]; then
  echo "Not found: $WATCHFACE_XML"
  exit 1
fi

if [ ! -f "$VALIDATOR_JAR" ]; then
  echo "WFF validator not found at $VALIDATOR_JAR. Building from google/watchface..."
  BUILD_DIR="$CACHE_DIR/watchface-build"
  mkdir -p "$CACHE_DIR"
  if [ ! -d "$BUILD_DIR/third_party/wff" ]; then
    git clone --depth 1 https://github.com/google/watchface.git "$BUILD_DIR"
  fi
  (cd "$BUILD_DIR/third_party/wff" && ./gradlew :specification:validator:executable-jar -q)
  cp "$BUILD_DIR/third_party/wff/specification/validator/build/libs/wff-validator.jar" "$VALIDATOR_JAR"
  echo "Validator built and cached at $VALIDATOR_JAR"
fi

java -jar "$VALIDATOR_JAR" "$WFF_VERSION" "$WATCHFACE_XML"
