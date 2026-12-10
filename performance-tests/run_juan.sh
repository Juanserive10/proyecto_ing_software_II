#!/usr/bin/env bash
# Ejecuta los 3 escenarios de las 15 pruebas de Juan contra el API Gateway.
# Uso: ./performance-tests/run_juan.sh [normal pico estres]
# Variables: GATEWAY_URL (por defecto http://localhost:8000; en Kubernetes http://$(minikube -p andina ip))
#            RESULTADOS_DIR (carpeta de salida dentro de performance-tests/, por defecto resultados_juan)
set -euo pipefail

cd "$(dirname "$0")"
GATEWAY_URL="${GATEWAY_URL:-http://localhost:8000}"
RESULTADOS_DIR="${RESULTADOS_DIR:-resultados_juan}"
if [ "$#" -gt 0 ]; then
  SCENARIOS=("$@")
else
  SCENARIOS=(normal pico estres)
fi
mkdir -p "$RESULTADOS_DIR"

for s in "${SCENARIOS[@]}"; do
  echo "=== Escenario Juan: $s ==="
  if command -v locust >/dev/null 2>&1; then
    SCENARIO="$s" GATEWAY_URL="$GATEWAY_URL" locust \
      -f locustfile.py --headless --host "$GATEWAY_URL" \
      --csv "$RESULTADOS_DIR/$s" --html "$RESULTADOS_DIR/$s.html" \
      --only-summary 2>&1 | tee "$RESULTADOS_DIR/$s.log" || true
  else
    LOCUST_IMAGE="${LOCUST_IMAGE:-locustio/locust:2.37.10}"
    docker run --rm --network host \
      -e SCENARIO="$s" -e GATEWAY_URL="$GATEWAY_URL" \
      -v "$PWD:/mnt/locust" -w /mnt/locust "$LOCUST_IMAGE" \
      -f locustfile.py --headless --host "$GATEWAY_URL" \
      --csv "$RESULTADOS_DIR/$s" --html "$RESULTADOS_DIR/$s.html" \
      --only-summary 2>&1 | tee "$RESULTADOS_DIR/$s.log" || true
  fi
done
