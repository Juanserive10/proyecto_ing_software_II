#!/usr/bin/env bash
# Ejecuta los escenarios de las 15 pruebas de Cristian contra el API Gateway.
# Uso: ./performance-tests/run_cristian.sh [normal pico estres spike resistencia]
# Variables: GATEWAY_URL (por defecto http://localhost:8000; en Kubernetes http://$(minikube -p andina ip))
#            RESULTADOS_DIR (carpeta de salida dentro de performance-tests/, por defecto resultados_cristian)
set -euo pipefail

cd "$(dirname "$0")"
GATEWAY_URL="${GATEWAY_URL:-http://localhost:8000}"
LOCUST_IMAGE="${LOCUST_IMAGE:-locustio/locust:2.37.10}"
SCENARIOS=("${@:-normal pico estres spike resistencia}")
RESULTADOS_DIR="${RESULTADOS_DIR:-resultados_cristian}"
mkdir -p "$RESULTADOS_DIR"

for s in ${SCENARIOS[@]}; do
  echo "=== Escenario: $s ==="
  docker run --rm --network host -u "$(id -u):$(id -g)" \
    -e SCENARIO="$s" -e GATEWAY_URL="$GATEWAY_URL" \
    -v "$PWD:/mnt/locust" -w /mnt/locust "$LOCUST_IMAGE" \
    -f locustfile_cristian.py --headless --host "$GATEWAY_URL" \
    --csv "$RESULTADOS_DIR/$s" --html "$RESULTADOS_DIR/$s.html" \
    --only-summary 2>&1 | tee "$RESULTADOS_DIR/$s.log" || true
done
