#!/bin/bash
# vita-cycle.sh <scenario> [label] : one fully automatic measurement on the console, no human in the loop.
#   build benchmark VPK -> install (only if the package changed) -> upload scenario -> launch -> wait for the end marker
#   -> download trace/log -> analyze -> short verdict (<= 25 lines). Raw output goes to work/traces/vita-60/<label>/.
# Needs (WSL): a paired Vita agent, VitaSDK and the data pack on the console.
# Options by environment: NO_BUILD=1 (reuse the last package), FIXTURE=<save file> (copied to bench/save/NGUSaveSteam.txt),
#   BUILD_VARS="NGU_VITA_FAST_CLOCKS=OFF ..." (extra CMake switches), BASELINE=<summary.json>,
#   VITA_CONSOLE=<suffix> with its own VITA_AGENT: a second console (its installed package is remembered apart).
# Stops with ONE line on: console unreachable, build failure, no end marker (crash or far too slow), trace missing.
set -uo pipefail
benchmark_build=${NGU_VITA_BUILD_DIR:-}
R=$(cd "$(dirname "$0")/.." && pwd); cd "$R"
. "$R/tools/environment.sh"
SC=${1:?scenario name (scenarios/<name>.txt) or file}; LABEL=${2:-$(basename "$SC" .txt)-$(date +%m%d-%H%M)}
[ -f "$SC" ] || SC="$NGU_VITA_REPO/scenarios/$SC.txt"
[ -f "$SC" ] || { echo "no such scenario: $SC"; exit 2; }
SC=$(realpath "$SC")  # the agent wrapper may run from another directory: absolute paths only
A() { bash "$VITA_AGENT" "$@"; }
TRACES=$NGU_WORK/traces/vita-60
OUT=$TRACES/$LABEL; mkdir -p "$OUT"
export NGU_VITA_BUILD_DIR=${benchmark_build:-$NGU_BUILD/vita/bench}
A app running > "$OUT/agent.json" 2>&1 || { echo "console unreachable (agent: $(head -c 150 "$OUT/agent.json" | tr '\n' ' '))"; exit 3; }
if [ -z "${NO_BUILD:-}" ]; then
  env NGU_VITA_BENCHMARK=ON ${BUILD_VARS:-} bash "$NGU_VITA_REPO/build.sh" > "$OUT/build.log" 2>&1 || { echo "build failed:"; tail -8 "$OUT/build.log"; exit 4; }
fi
PKG=$NGU_VITA_BUILD_DIR/nguidle.vpk; SUM=$(sha256sum < "$PKG" | cut -c1-16)
if [ "$(cat "$TRACES/.last-deployed${VITA_CONSOLE:-}" 2>/dev/null)" != "$SUM" ]; then
  bash "$NGU_VITA_REPO/deploy.sh" > "$OUT/deploy.log" 2>&1 || { echo "install failed:"; tail -4 "$OUT/deploy.log"; exit 5; }
  echo "$SUM" > "$TRACES/.last-deployed${VITA_CONSOLE:-}"
fi
B=ux0:data/nguidle/bench
for f in trace.bin done.txt host.txt; do A fs trash $B/$f > /dev/null 2>&1; done
A fs trash ux0:data/nguidle/log.txt > /dev/null 2>&1
[ -z "${KEEP_SAVES:-}" ] && A fs trash $B/save > /dev/null 2>&1  # scenarios start from a clean profile (a stale slot asks to overwrite)
if [ -n "${FIXTURE:-}" ]; then  # the folder was just trashed: without it the upload fails and the run starts on an empty profile
  A fs mkdir $B/save > /dev/null 2>&1
  A fs upload "$FIXTURE" $B/save/NGUSaveSteam.txt --overwrite > "$OUT/fixture.log" 2>&1 || { echo "save upload failed: $(tail -c 200 "$OUT/fixture.log")"; exit 6; }
fi
# the agent skips an upload whose content it already sent once (even if the file was removed since): make every upload unique
{ cat "$SC"; echo "# run $(date +%s)"; } > "$OUT/scenario.txt"
A fs upload "$OUT/scenario.txt" $B/scenario.txt --overwrite > "$OUT/upload.log" 2>&1 || { echo "scenario upload failed"; exit 6; }
TICKS=$(grep -E '^[0-9]+ ' "$SC" | tail -1 | cut -d' ' -f1); LIMIT=$(( TICKS / 30 * 3 / 2 + 180 ))
A app launch NGUI00001 > "$OUT/launch.log" 2>&1
# the host reports whether it found the scenario within about a minute of start-up: fail fast instead of waiting the whole run
for i in 1 2 3 4 5 6; do
  sleep 20; rm -f "$OUT/host-early.txt"; A fs download $B/host.txt "$OUT/host-early.txt" > /dev/null 2>&1
  grep -aq "Scenario:" "$OUT/host-early.txt" 2>/dev/null && break
done
grep -aq "Scenario: 0" "$OUT/host-early.txt" 2>/dev/null || { echo "scenario not loaded by the app (see $OUT/host-early.txt)"; A app close NGUI00001 > /dev/null 2>&1; exit 8; }
T0=$(date +%s); DONE=
while [ $(( $(date +%s) - T0 )) -lt $LIMIT ]; do
  sleep 30
  rm -f "$OUT/done.txt"; A fs download $B/done.txt "$OUT/done.txt" > /dev/null 2>&1
  [ -s "$OUT/done.txt" ] && { DONE=1; break; }
done
for f in trace.bin host.txt; do A fs download $B/$f "$OUT/$f" > /dev/null 2>&1; done
A fs download ux0:data/nguidle/log.txt "$OUT/log.txt" > /dev/null 2>&1
A app close NGUI00001 > /dev/null 2>&1
# scenarios with `shot` lines: fetch the screenshots (bench/shotN.tga) and make PNGs for a look by eye
if grep -qE '^[0-9]+ shot' "$SC"; then
  mkdir -p "$OUT/shots"
  for n in $(seq 1 $(grep -cE '^[0-9]+ shot' "$SC")); do
    for try in 1 2 3 4; do
      rm -f "$OUT/shots/shot$n.tga"; A fs download $B/shot$n.tga "$OUT/shots/shot$n.tga" > /dev/null 2>&1
      [ "$(stat -c %s "$OUT/shots/shot$n.tga" 2>/dev/null || echo 0)" -ge 2088978 ] && break; sleep 3
    done
    if [ "$(stat -c %s "$OUT/shots/shot$n.tga" 2>/dev/null || echo 0)" -ge 2088978 ]; then
      python3 tools/tga2png.py "$OUT/shots/shot$n.tga" 2>/dev/null && A fs trash $B/shot$n.tga > /dev/null 2>&1
    else echo "lost shot$n"; fi
  done
  echo "screenshots: $(ls "$OUT/shots"/*.png 2>/dev/null | wc -l) in $OUT/shots"
fi
if [ -z "$DONE" ]; then echo "no end marker after ${LIMIT}s (crash or far too slow); last log lines:"; tail -n 5 "$OUT/log.txt" 2>/dev/null; fi
[ -s "$OUT/trace.bin" ] || { echo "no trace downloaded"; exit 7; }
BASE=${BASELINE:-$TRACES/baseline.json}; EXTRA=(); [ -f "$BASE" ] && EXTRA=(--baseline "$BASE")
echo "== $LABEL ($(basename "$SC"), package $SUM)"
# what a published figure must state: commits, package, build switches, clocks the startup log reports
python3 - "$OUT" "$(basename "$SC" .txt)" "$SUM" "${BUILD_VARS:-}" <<'PY'
import json, re, subprocess, sys
out, scenario, package, build_vars = sys.argv[1:5]
git = lambda *args: subprocess.run(["git", *args], capture_output=True, text=True).stdout.strip()
try:
    host = open(out + "/host.txt", errors="replace").read()
except OSError:
    host = ""
clocks = re.search(r"Clocks [^\n]*", host)
json.dump({"scenario": scenario, "vita_commit": git("rev-parse", "--short=12", "HEAD"), "engine_commit": git("-C", "engine", "rev-parse", "--short=12", "HEAD"),
           "package": package, "build_vars": build_vars, "clocks": clocks.group(0)[7:].strip() if clocks else "unknown"}, open(out + "/meta.json", "w"))
PY
python3 tools/vita-trace.py "$OUT/trace.bin" --scenario "$SC" --log "$OUT/log.txt" --host "$OUT/host.txt" --save "$OUT/summary.json" "${EXTRA[@]}" | tee "$OUT/report.txt"
grep -a "\[autoplay\] check" "$OUT/log.txt" | head -3
python3 tools/vita-budget.py "$OUT" ${BASELINE:+--baseline "$BASELINE"} || true  # the verdict is informational here; CI-style gating uses the exit code
