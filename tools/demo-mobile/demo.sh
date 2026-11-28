#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/../.."

case "${1:-test}" in
    test) runs=1 ;;
    validate) runs=3 ;;
    *) echo "Usage : $0 [test|validate]" >&2; exit 2 ;;
esac

fail() {
    echo "[$1] $2" >&2
    exit 1
}

# Configuration locale : fichier optionnel puis variables obligatoires.
if [[ -n "${DEMO_ENV_FILE:-}" ]]; then
    [[ -r "$DEMO_ENV_FILE" ]] || fail "Configuration" "Fichier local DEMO_ENV_FILE introuvable ou illisible : $DEMO_ENV_FILE"
    source "$DEMO_ENV_FILE"
fi
[[ -n "${DEMO_PHONE_UDID:-}" ]] || fail "Configuration" "Configuration locale absente : exporter DEMO_PHONE_UDID avec l’identifiant USB de l’iPhone ou le définir dans DEMO_ENV_FILE."
[[ -n "${APPIUM_HOME:-}" ]] || fail "Configuration" "Configuration locale absente : exporter APPIUM_HOME avec le chemin du pilote XCUITest validé ou le définir dans DEMO_ENV_FILE."
export DEMO_PHONE_UDID APPIUM_HOME

# uv et environnement Python du projet.
command -v uv >/dev/null || fail "uv" "uv introuvable dans le PATH."
uv lock --check --offline >/dev/null 2>&1 || fail "uv" "uv.lock ne correspond pas à pyproject.toml. Vérifier le verrou avant toute exécution."
python_version=$(uv run --locked --no-sync python -c 'import platform; print(platform.python_version())' 2>/dev/null) ||
    fail "Python" "Interpréteur du projet indisponible. Installer Python 3.14.6 puis exécuter uv sync --locked."
[[ "$python_version" == 3.14.6 ]] || fail "Python" "Python $python_version dans .venv au lieu de 3.14.6. Recréer l’environnement avec uv sync --locked."
uv sync --locked --offline --check >/dev/null 2>&1 ||
    fail "Python" "Dépendances de .venv différentes du verrou. Exécuter uv sync --locked."
uv run --locked --no-sync python -c 'import robot, AppiumLibrary, appium, robotcode' 2>/dev/null ||
    fail "Python" "Robot Framework, AppiumLibrary, le client Appium ou RobotCode est introuvable dans .venv. Exécuter uv sync --locked."

# Appium et relais USB.
command -v appium >/dev/null || fail "Appium" "Ajouter Appium 4.0.2 au PATH."
[[ -d "$APPIUM_HOME/node_modules/appium-xcuitest-driver" ]] || fail "Appium" "Pilote XCUITest absent de APPIUM_HOME : $APPIUM_HOME"
command -v node >/dev/null || fail "Relais USB" "Node.js introuvable dans le PATH."
[[ -d "$APPIUM_HOME/node_modules/appium-xcuitest-driver/node_modules/appium-ios-remotexpc" ]] ||
    fail "Relais USB" "Module appium-ios-remotexpc absent du pilote XCUITest de APPIUM_HOME."
for port in 18100 14723; do
    if lsof -nP -iTCP:"$port" -sTCP:LISTEN >/dev/null; then
        fail "Ports" "Le port $port est déjà occupé."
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
    if ! kill -0 "$usb_pid" 2>/dev/null; then
        fail "Relais USB" "Le relais USB s’est arrêté. Consulter $output_dir/usb.log."
    fi
    if grep -q "Connexion USB à WDA impossible" "$output_dir/usb.log" 2>/dev/null; then
        fail "WDA" "Le relais ne joint pas WDA sur le port 8100 de l’iPhone. Déverrouiller l’iPhone, vérifier le câble et le runner lancé dans Xcode."
    fi
    fail "WDA" "WDA ne répond pas prêt via le relais USB. Vérifier le runner lancé dans Xcode et l’iPhone déverrouillé."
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
    fail "Appium" "Appium indisponible. Consulter $output_dir/appium.log."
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
