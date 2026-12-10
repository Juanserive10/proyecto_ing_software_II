#!/usr/bin/env bash
# Construye las imágenes, las carga en minikube y aplica los manifiestos de k8s/.
# Uso: ./k8s/desplegar.sh [perfil-minikube]   (por defecto: andina)
set -euo pipefail

PERFIL="${1:-andina}"
RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
K8S="$RAIZ/k8s"

echo "==> Construyendo imágenes"
docker build -t andina/api-gateway:1.0 "$RAIZ/api-gateway"
docker build -t andina/usuarios-service:1.0 "$RAIZ/services/usuarios-service"
docker build -t andina/catalogo-service:1.0 "$RAIZ/services/catalogo-service"
docker build -t andina/inventario-service:1.0 "$RAIZ/services/inventario-service"
docker build -t andina/abastecimiento-service:1.0 "$RAIZ/services/abastecimiento-service"
docker build -t andina/ventas-service:1.0 "$RAIZ/services/ventas-service"
docker build -t andina/reportes-service:1.0 "$RAIZ/services/reportes-service"
# Mismo origen que el Ingress: el navegador llama a ./api/... (nunca a :5001-:5006)
docker build -t andina/frontend:1.0 --build-arg VITE_GATEWAY_URL=. "$RAIZ/frontend"

echo "==> Cargando imágenes en minikube ($PERFIL)"
for img in api-gateway usuarios-service catalogo-service inventario-service abastecimiento-service ventas-service reportes-service frontend; do
  minikube -p "$PERFIL" image load "andina/$img:1.0" --overwrite=true
done

echo "==> Aplicando manifiestos"
kubectl apply -f "$K8S/namespace.yaml"
kubectl apply -f "$K8S/configmap.yaml" -f "$K8S/secret.yaml"
# Resto de manifiestos (incluye los de otros integrantes si existen en k8s/)
find "$K8S" -maxdepth 1 -name '*.yaml' ! -name namespace.yaml ! -name configmap.yaml ! -name secret.yaml \
  -print0 | sort -z | xargs -0 -n1 kubectl apply -f

# Reinicia los pods para que tomen las imágenes recién cargadas (mismo tag 1.0)
kubectl -n andina-inventory rollout restart deployment \
  api-gateway usuarios-service catalogo-service inventario-service abastecimiento-service ventas-service reportes-service frontend

echo "==> Esperando a que los despliegues estén listos"
for d in mysql-usuarios mysql-catalogo mysql-inventario mysql-abastecimiento mysql-ventas mysql-reportes rabbitmq \
  usuarios-service catalogo-service inventario-service abastecimiento-service ventas-service reportes-service api-gateway frontend; do
  kubectl -n andina-inventory rollout status deployment "$d" --timeout=300s
done

echo
echo "Listo. Entrada única por el Ingress: http://$(minikube -p "$PERFIL" ip)/  (API en /api/...)"
