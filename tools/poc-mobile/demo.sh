#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/../.."
if [[ -n "${DEMO_ENV_FILE:-}" ]]; then
    source "$DEMO_ENV_FILE"
fi

output_root=${DEMO_OUTPUT_DIR:-results/poc-mobile}

check_wda() {
    curl -fsS --max-time 4 http://127.0.0.1:18100/status |
        uv run --locked --no-sync python -c 'import json, sys; sys.exit(json.load(sys.stdin).get("value", {}).get("ready") is not True)' 2>/dev/null
}

run_test() {
    local output_dir
    mkdir -p "$output_root"
    output_dir=$(mktemp -d "$output_root/robot.XXXXXX")
    uv run --locked --no-sync robotcode robot --outputdir "$output_dir" tests/poc-mobile
}

case "${1:-}" in
    status)
        if check_wda; then
            echo "WebDriverAgent prêt."
        else
            echo "WebDriverAgent indisponible sur le relais USB." >&2
            exit 1
        fi
        exit
        ;;
    test)
        : "${DEMO_PHONE_UDID:?Exporter DEMO_PHONE_UDID avec l’identifiant USB de l’iPhone}"
        if ! check_wda; then
            echo "WebDriverAgent indisponible sur le relais USB." >&2
            exit 1
        fi
        run_test
        exit
        ;;
    serve|validate) ;;
    *) echo "Usage : $0 {serve|status|test|validate}" >&2; exit 2 ;;
esac

: "${DEMO_PHONE_UDID:?Exporter DEMO_PHONE_UDID avec l’identifiant USB de l’iPhone}"
: "${APPIUM_HOME:?Exporter APPIUM_HOME avec le chemin du pilote XCUITest validé}"
for port in 18100 14723; do
    if lsof -nP -iTCP:"$port" -sTCP:LISTEN >/dev/null; then
        echo "Le port $port est déjà occupé." >&2
        exit 1
    fi
done

mkdir -p "$output_root"
logs=$(mktemp -d "$output_root/services.XXXXXX")
usb_pid=
appium_pid=
cleanup() {
    for pid in "$appium_pid" "$usb_pid"; do
        if [[ -n "$pid" ]]; then
            kill "$pid" 2>/dev/null || true
            wait "$pid" 2>/dev/null || true
        fi
    done
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

node tools/poc-mobile/usb-relay.mjs >"$logs/usb.log" 2>&1 &
usb_pid=$!
appium --address 127.0.0.1 --port 14723 >"$logs/appium.log" 2>&1 &
appium_pid=$!

ready=false
for attempt in {1..8}; do
    kill -0 "$usb_pid" "$appium_pid" 2>/dev/null || break
    if curl -fsS --max-time 2 http://127.0.0.1:14723/status >/dev/null 2>&1 &&
        check_wda 2>/dev/null; then
        ready=true
        break
    fi
    sleep 1
done
if [[ "$ready" != true ]]; then
    echo "Appium ou WDA indisponible. Vérifier le câble, l’iPhone et le runner Xcode. Journaux dans $logs." >&2
    exit 1
fi

echo "Appium et WDA prêts. Journaux dans $logs."
if [[ "$1" == serve ]]; then
    while kill -0 "$usb_pid" "$appium_pid" 2>/dev/null; do sleep 1; done
else
    for attempt in 1 2 3; do
        echo "Exécution $attempt/3"
        run_test
    done
fi
