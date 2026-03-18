#!/bin/sh

#
# Gradle start-up script. Uses wrapper jar if valid; otherwise bootstraps
# by downloading the Gradle distribution and running it.
#

app_path=$0
while [ -h "$app_path" ]; do
  ls=$(ls -ld "$app_path")
  link=${ls#*' -> '}
  case $link in
    /*) app_path=$link ;;
    *) app_path=$(dirname "$app_path")/$link ;;
  esac
done
APP_HOME=$(cd -P "${app_path%/*}" >/dev/null && pwd) || exit
APP_BASE_NAME=${0##*/}

warn () { echo "$*" >&2; }
die () { echo; echo "$*"; echo; exit 1; } >&2

if [ -n "$JAVA_HOME" ]; then
  JAVACMD="$JAVA_HOME/bin/java"
  [ ! -x "$JAVACMD" ] && die "ERROR: JAVA_HOME is set to an invalid directory: $JAVA_HOME"
else
  JAVACMD=java
  command -v java >/dev/null 2>&1 || die "ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH."
fi

GRADLE_USER_HOME="${GRADLE_USER_HOME:-$HOME/.gradle}"
WRAPPER_JAR="$APP_HOME/gradle/wrapper/gradle-wrapper.jar"
GRADLE_DIST_URL="https://services.gradle.org/distributions/gradle-9.3.1-bin.zip"
GRADLE_DIST_NAME="gradle-9.3.1"
GRADLE_CACHE_DIR="$GRADLE_USER_HOME/wrapper/dists/gradle-9.3.1-bin"
GRADLE_HOME="$GRADLE_CACHE_DIR/$GRADLE_DIST_NAME"

run_jar() {
  exec "$JAVACMD" -Dorg.gradle.appname="$APP_BASE_NAME" \
    -Dfile.encoding=UTF-8 -Xmx64m -Xms64m \
    -jar "$WRAPPER_JAR" "$@"
}

# Use wrapper jar only if it exists and has a Main-Class (runnable)
if [ -f "$WRAPPER_JAR" ]; then
  if unzip -q -l "$WRAPPER_JAR" META-INF/MANIFEST.MF >/dev/null 2>&1 && \
     unzip -p "$WRAPPER_JAR" META-INF/MANIFEST.MF 2>/dev/null | grep -q "Main-Class:"; then
    run_jar "$@"
  fi
fi

# Bootstrap: download Gradle distribution and run bin/gradle
if [ ! -x "$GRADLE_HOME/bin/gradle" ]; then
  echo "Gradle wrapper jar not runnable; bootstrapping Gradle 9.3.1..."
  mkdir -p "$GRADLE_CACHE_DIR"
  TMP_ZIP=$(mktemp -t gradle-bin.zip.XXXXXX)
  if ! curl -sL "$GRADLE_DIST_URL" -o "$TMP_ZIP"; then
    rm -f "$TMP_ZIP"
    die "Failed to download Gradle from $GRADLE_DIST_URL"
  fi
  (cd "$GRADLE_CACHE_DIR" && unzip -q -o "$TMP_ZIP")
  rm -f "$TMP_ZIP"
  if [ ! -x "$GRADLE_HOME/bin/gradle" ]; then
    die "Gradle distribution not found at $GRADLE_HOME after download."
  fi
  echo "Gradle installed at $GRADLE_HOME"
fi

exec "$GRADLE_HOME/bin/gradle" "$@"
