#!/usr/bin/env bash
# Install JDK and Android-related packages for Wear OS watch face build on Ubuntu.
# Run with: sudo ./scripts/install-ubuntu-deps.sh

set -e
export DEBIAN_FRONTEND=noninteractive

apt-get update
apt-get install -y \
  openjdk-21-jdk \
  adb \
  unzip \
  curl

# Optional: 32-bit libs if you run Android emulator on 64-bit host
# apt-get install -y libc6:i386 libncurses5:i386 libstdc++6:i386 lib32z1

echo "JDK and adb installed. Java version:"
java -version 2>&1 || true
echo "Next: run ./scripts/setup-android-sdk.sh (no sudo) to install Android SDK."
