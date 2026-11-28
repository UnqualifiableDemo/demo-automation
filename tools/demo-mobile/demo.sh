#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/../.."

case "${1:-test}" in
    test) runs=1 ;;
    validate) runs=3 ;;
    *) echo "Usage : $0 [test|validate]" >&2; exit 2 ;;
esac

if [[ -n "${DEMO_ENV_FILE:-}" ]]; then
    source "$DEMO_ENV_FILE"
fi

: "${DEMO_PHONE_UDID:?Exporter DEMO_PHONE_UDID avec l’identifiant USB de l’iPhone}"
: "${APPIUM_HOME:?Exporter APPIUM_HOME avec le chemin du pilote XCUITest validé}"
export DEMO_PHONE_UDID APPIUM_HOME

command -v appium >/dev/null || { echo "Ajouter Appium 4.0.2 au PATH." >&2; exit 1; }
for port in 18100 14723; do
    if lsof -nP -iTCP:"$port" -sTCP:LISTEN >/dev/null; then
        echo "Le port $port est déjà occupé." >&2
        exit 1
    fi
done

output_root=${DEMO_OUTPUT_DIR:-results/demo-mobile}
mkdir -p "$output_root"
output_dir=$(mktemp -d "$output_root/session.XXXXXX")
echo "Journaux et rapports dans $output_dir."

usb_pid=
appium_pid=
robot_pid=
cleanup() {
    for pid in "$robot_pid" "$appium_pid" "$usb_pid"; do
        if [[ -n "$pid" ]]; then
            kill "$pid" 2>/dev/null || true
            wait "$pid" 2>/dev/null || true
        fi
    done
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

check_ready() {
    curl -fsS --max-time 2 "$1/status" |
        uv run --locked --no-sync python -c 'import json, sys; sys.exit(json.load(sys.stdin).get("value", {}).get("ready") is not True)'
}

node tools/poc-mobile/usb-relay.mjs >"$output_dir/usb.log" 2>&1 &
usb_pid=$!
wda_ready=false
for attempt in {1..8}; do
    kill -0 "$usb_pid" 2>/dev/null || break
    if check_ready http://127.0.0.1:18100 2>/dev/null; then
        wda_ready=true
        break
    fi
    sleep 1
done
if [[ "$wda_ready" != true ]]; then
    echo "WDA indisponible. Déverrouiller l’iPhone et vérifier le runner lancé dans Xcode et le câble USB." >&2
    exit 1
fi

appium --address 127.0.0.1 --port 14723 >"$output_dir/appium.log" 2>&1 &
appium_pid=$!
appium_ready=false
for attempt in {1..8}; do
    kill -0 "$appium_pid" 2>/dev/null || break
    if check_ready http://127.0.0.1:14723 2>/dev/null; then
        appium_ready=true
        break
    fi
    sleep 1
done
if [[ "$appium_ready" != true ]]; then
    echo "Appium indisponible. Consulter $output_dir/appium.log." >&2
    exit 1
fi

for ((run=1; run<=runs; run++)); do
    echo "Exécution $run/$runs"
    uv run --locked --no-sync robotcode robot --outputdir "$output_dir/robot-$run" tests/mobile &
    robot_pid=$!
    status=0
    wait "$robot_pid" || status=$?
    robot_pid=
    if (( status != 0 )); then
        exit "$status"
    fi
done
