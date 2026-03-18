#!/usr/bin/env bash
# Build the google/watchface memory-footprint tool and run it against this
# project's release AAB. Run after: ./gradlew bundleRelease
# See: https://github.com/google/watchface/tree/main/play-validations

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
CACHE_DIR="${WFF_VALIDATOR_CACHE:-$PROJECT_ROOT/.cache}"
BUILD_DIR="$CACHE_DIR/watchface-build"
AAB="${1:-$PROJECT_ROOT/app/build/outputs/bundle/release/app-release.aab}"
SCHEMA_VERSION=4

if [ ! -f "$AAB" ]; then
  echo "AAB not found: $AAB"
  echo "Build it first: ./gradlew bundleRelease"
  exit 1
fi

if [ ! -d "$BUILD_DIR/play-validations" ]; then
  echo "Cloning google/watchface (for play-validations)..."
  mkdir -p "$CACHE_DIR"
  git clone --depth 1 https://github.com/google/watchface.git "$BUILD_DIR"
fi

JAR="$BUILD_DIR/play-validations/memory-footprint/build/libs/memory-footprint.jar"
if [ ! -f "$JAR" ]; then
  echo "Building memory-footprint executable jar..."
  (cd "$BUILD_DIR/play-validations" && ./gradlew :memory-footprint:executable-jar -q)
fi

echo "Running memory-footprint on $AAB (schema version $SCHEMA_VERSION)..."
java -jar "$JAR" --watch-face "$AAB" --schema-version "$SCHEMA_VERSION" \
  --ambient-limit-mb 10 --active-limit-mb 100 \
  --apply-v1-offload-limitations --estimate-optimization
