#!/bin/sh

#
# Gradle start up script for POSIX.
# See https://docs.gradle.org/current/userguide/gradle_wrapper.html
#

# Resolve links: $0 may be a link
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

# Use the maximum available, or set MAX_FD != -1 to use that value.
MAX_FD=maximum

warn () { echo "$*" >&2; }
die () { echo; echo "$*"; echo; exit 1; } >&2

# Determine the Java command to use to start the JVM.
if [ -n "$JAVA_HOME" ]; then
  JAVACMD="$JAVA_HOME/bin/java"
  [ ! -x "$JAVACMD" ] && die "ERROR: JAVA_HOME is set to an invalid directory: $JAVA_HOME"
else
  JAVACMD=java
  command -v java >/dev/null 2>&1 || die "ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH."
fi

# Add default JVM options here.
DEFAULT_JVM_OPTS='-Dfile.encoding=UTF-8 "-Xmx64m" "-Xms64m"'

# Collect arguments for the java command.
set -- \
  "-Dorg.gradle.appname=$APP_BASE_NAME" \
  -jar "$APP_HOME/gradle/wrapper/gradle-wrapper.jar" \
  "$@"

exec "$JAVACMD" "$@"
