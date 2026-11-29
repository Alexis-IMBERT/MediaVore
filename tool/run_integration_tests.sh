#!/usr/bin/env bash
# Runs integration_test/app_test.dart on the connected Android device or
# emulator (#473). On failure, keeps a screenshot and the device log next to
# the test output, in $OUT_DIR (default build/integration_test).
#
# Used by .github/workflows/nightly.yml inside android-emulator-runner, whose
# `script:` runs each line as a separate shell command.
set -uo pipefail

out_dir="${OUT_DIR:-build/integration_test}"
mkdir -p "$out_dir"

adb logcat -c || true
flutter test integration_test/app_test.dart --reporter expanded 2>&1 |
  tee "$out_dir/test-output.txt"
status=${PIPESTATUS[0]}

if [ "$status" -ne 0 ]; then
  echo "Integration tests failed (exit $status): collecting device state in $out_dir"
  adb exec-out screencap -p > "$out_dir/screen.png" || true
  adb logcat -d > "$out_dir/logcat.txt" || true
fi
exit "$status"
