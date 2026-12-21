#!/bin/bash
# Runs integration_test/store_screens_test.dart on a booted simulator and saves
# a screenshot each time the test prints SHOT:<name>.
# Usage: tool/capture_store_shots.sh <simulator-udid> <iphone|ipad>
set -uo pipefail
udid=$1
out=store/raw/$2
mkdir -p "$out"
xcrun simctl status_bar "$udid" override --time 9:41 --batteryState charged --batteryLevel 100 --cellularBars 4 --wifiBars 3
flutter test integration_test/store_screens_test.dart -d "$udid" 2>&1 | while IFS= read -r line; do
  echo "$line"
  if [[ $line =~ SHOT:([a-z0-9_]+) ]]; then
    sleep 1.5
    xcrun simctl io "$udid" screenshot "$out/${BASH_REMATCH[1]}.png" >/dev/null 2>&1
    echo ">> saved $out/${BASH_REMATCH[1]}.png"
  fi
done
