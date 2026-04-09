#!/bin/bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEST_DIR="$ROOT_DIR/testing"
CIRC_DIR="$TEST_DIR/circ_files"
REF_DIR="$TEST_DIR/reference_output"
OUT_DIR="$TEST_DIR/student_output"
LOGISIM_JAR="$ROOT_DIR/logisim-evolution-4.1.0-all.jar"

resolve_logisim_cmd() {
  if command -v logisim-evolution >/dev/null 2>&1; then
    printf '%s\n' "logisim-evolution"
    return 0
  fi

  if [[ -x /opt/logisim-evolution/bin/logisim-evolution ]]; then
    printf '%s\n' "/opt/logisim-evolution/bin/logisim-evolution"
    return 0
  fi

  if command -v java >/dev/null 2>&1 && [[ -f "$LOGISIM_JAR" ]]; then
    printf '%s\n' "java"
    return 0
  fi

  printf '%s\n' "Unable to find a usable Logisim executable. Tried: logisim-evolution, /opt/logisim-evolution/bin/logisim-evolution, and java -jar $LOGISIM_JAR" >&2
  return 1
}

LOGISIM_CMD="$(resolve_logisim_cmd)"

run_test() {
  local description="$1"
  local circ_name="$2"
  local ref_name="$3"
  local out_name="$4"
  local tmp_output
  local -a logisim_args

  tmp_output="$(mktemp)"

  if [[ "$LOGISIM_CMD" == "java" ]]; then
    logisim_args=(-jar "$LOGISIM_JAR" --tty table "$CIRC_DIR/$circ_name")
  else
    logisim_args=(--tty table "$CIRC_DIR/$circ_name")
  fi

  "$LOGISIM_CMD" "${logisim_args[@]}" > "$tmp_output"

  if awk -v out="$OUT_DIR/$out_name" '
    BEGIN {
      ok = 1
    }
    NR == FNR {
      ref[++n] = $0
      next
    }
    FNR <= n {
      seen = FNR
      print > out
      if ($0 !~ ("^" ref[FNR] "$")) {
        ok = 0
      }
    }
    END {
      if (seen < n) {
        ok = 0
      }
      if (ok == 0) {
        exit 1
      }
    }
  ' "$REF_DIR/$ref_name" "$tmp_output"; then
    printf '\tPASSED test: %s\n' "$description"
    rm -f "$tmp_output"
    return 0
  else
    printf '\tFAILED test: %s (Did not match expected output)\n' "$description"
    rm -f "$tmp_output"
    return 1
  fi
}

cp "$ROOT_DIR/ex3.circ" "$ROOT_DIR/ex4.circ" "$ROOT_DIR/ex5.circ" "$CIRC_DIR/"
rm -rf "$OUT_DIR"
mkdir -p "$OUT_DIR"

echo "Testing files..."
passed=0
failed=0

if run_test "Exercise 3 (Practice with Advanced features) test" "ex3_test.circ" "ex3_test.out" "ex3_test.out"; then
  passed=$((passed + 1))
else
  failed=$((failed + 1))
fi

if run_test "Exercise 4 (Rotate Right) test" "ex4_test.circ" "ex4_test.out" "ex4_test.out"; then
  passed=$((passed + 1))
else
  failed=$((failed + 1))
fi

if run_test "Exercise 5 (Runing LED) test" "ex5_test.circ" "ex5_test.out" "ex5_test.out"; then
  passed=$((passed + 1))
else
  failed=$((failed + 1))
fi

printf 'Passed %d/%d tests\n' "$passed" "$((passed + failed))"
