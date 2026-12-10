# Plan de 15 Pruebas de Rendimiento — Distribuidora Andina S.A.S.

- **Responsable:** Juan Sebastián Rivera Valencia
- **Herramienta:** Locust (trabajada en clase), archivo [`locustfile.py`](locustfile.py)
- **Punto de entrada:** Todas las peticiones se enrutan a través del API Gateway Laravel (`http://localhost:8000/api/...`) con token JWT (`RNF09`).
- **Criterio de aceptación (RNF06):** Tiempo de respuesta P95 `< 2000 ms` en operaciones de consulta bajo carga concurrente y tasa de error `< 1%`.
- **Escenarios:**
  - **Carga normal:** 30 usuarios concurrentes, ramp-up 5 u/s, duración 60s.
  - **Carga pico:** 100 usuarios concurrentes, ramp-up 15 u/s, duración 60s.
  - **Estrés:** 200 usuarios concurrentes, ramp-up 30 u/s, duración 60s.

| ID | Microservicio | Endpoint (vía Gateway) | Método | Escenario | Métricas objetivo |
| :--- | :--- | :--- | :---: | :--- | :--- |
| PR01 | Inventario | `/api/inventario/inventory/stock` | GET | Normal / Pico / Estrés | P95 < 500ms, RPS, % error |
| PR02 | Inventario | `/api/inventario/inventory/stock?id_bodega=1` | GET | Normal / Pico / Estrés | P95 < 400ms, RPS, % error |
| PR03 | Inventario | `/api/inventario/inventory/stock?id_producto=1` | GET | Normal / Pico / Estrés | P95 < 400ms, RPS, % error |
| PR04 | Inventario | `/api/inventario/inventory/movements?limit=50` | GET | Normal / Pico / Estrés | P95 < 800ms, RPS, % error |
| PR05 | Inventario | `/api/inventario/warehouses` | GET | Normal / Pico / Estrés | P95 < 300ms, RPS, % error |
| PR06 | Inventario | `/api/inventario/inventory/movements` (ENTRADA) | POST | Normal / Pico / Estrés | P95 < 1000ms, consistencia stock |
| PR07 | Inventario | `/api/inventario/inventory/transfers` | POST | Normal / Pico / Estrés | Atomicidad origen/destino, P95 < 1200ms |
| PR08 | Abastecimiento | `/api/abastecimiento/suppliers` | GET | Normal / Pico / Estrés | P95 < 500ms, RPS |
| PR09 | Abastecimiento | `/api/abastecimiento/purchase-orders` | GET | Normal / Pico / Estrés | P95 < 700ms, RPS |
| PR10 | Abastecimiento | `/api/abastecimiento/purchase-orders` | POST | Normal / Pico / Estrés | P95 < 1000ms, % error |
| PR11 | Ventas | `/api/ventas/sales` | GET | Normal / Pico / Estrés | P95 < 700ms, RPS |
| PR12 | Ventas | `/api/ventas/sales` (flujo `Ventas → Inventario`) | POST | Normal / Pico / Estrés | P95 < 1800ms, 0 ventas con stock negativo |
| PR13 | Reportes | `/api/reportes/reports/dashboard` | GET | Normal / Pico / Estrés | P95 < 600ms, RPS |
| PR14 | Reportes | `/api/reportes/alerts` | GET | Normal / Pico / Estrés | P95 < 500ms, RPS |
| PR15 | Reportes | `/api/reportes/reports/inventory` | GET | Normal / Pico / Estrés | P95 < 600ms, RPS |

## Ejecución y resultados

```bash
./performance-tests/run_juan.sh
python3 performance-tests/resumen_juan.py
```

Resultados documentados en [`RESULTADOS_JUAN.md`](RESULTADOS_JUAN.md) y evidencias CSV/HTML en `performance-tests/resultados_juan/`.

## Análisis de resultados (22-nov-2026)

| Escenario | Peticiones | Errores | P50 | P95 | req/s | ¿Cumple RNF06? |
| :--- | ---: | ---: | ---: | ---: | ---: | :---: |
| Carga normal (30 u) | 2 277 | 0 % | 15 ms | 66 ms | 37.90 | ✅ |
| Carga pico (100 u) | 7 459 | 0 % | 21 ms | 110 ms | 124.10 | ✅ |
| Estrés (200 u) | 9 761 | 0 % | 410 ms | 970 ms | 162.31 | ✅ |

**Hallazgos**

1. **Cero errores en las 19 497 peticiones totales** ejecutadas a través del API Gateway (`normal`, `pico` y `estres`), cumpliendo `RNF06` (`P95 < 2000 ms` y error `< 1%`) en las **15 pruebas (`PR01`–`PR15`)** de todos los escenarios.
2. **Detección y resolución de cuello de botella N+1:** en la primera corrida bajo carga, `GET /ventas/sales` (`PR11`) y `GET /abastecimiento/purchase-orders` (`PR09`) hacían carga perezosa (*lazy loading*) por cada detalle sin límite de paginación, saturando los workers del Gateway. Al agregar `selectinload`, `limit=100` por defecto, pool HTTP persistente y 2 workers en `ventas-service`, el P95 en carga pico bajó de **2 100 ms a 110 ms** y en estrés de **8 500 ms a 970 ms**.
3. **Integridad transaccional bajo concurrencia:** los bloqueos de fila (`SELECT ... FOR UPDATE`) en `inventario-service` y la compensación Saga en `ventas-service` mantuvieron consistencia total de existencias (`0` ventas con stock negativo).

## Entrega 4: resultados finales en Kubernetes y comparativa antes/después (09-dic-2026)

Las mismas 15 pruebas (`PR01`–`PR15`) se ejecutaron contra el clúster de Kubernetes (minikube, perfil `andina`, 4 CPU / 7 GB, Calico). Todas las peticiones entraron **por el Ingress** (`http://<ip-minikube>/api/...`) → API Gateway → `inventario` / `abastecimiento` / `ventas` / `reportes`.

| Configuración | Réplicas (`gateway` / `inventario` / `ventas` / `abastecimiento` / `reportes`) | HPA |
| :--- | :--- | :---: |
| **Antes** (línea base) | `1 / 1 / 1 / 1 / 1` | No |
| **Después** (`k8s/` completo) | `2→6 / 2→5 / 2→5 / 1 / 1` | Sí, 70 % CPU |

Tablas completas en [`COMPARATIVA_K8S_JUAN.md`](COMPARATIVA_K8S_JUAN.md), [`RESULTADOS_K8S_ANTES_JUAN.md`](RESULTADOS_K8S_ANTES_JUAN.md) y [`RESULTADOS_K8S_DESPUES_JUAN.md`](RESULTADOS_K8S_DESPUES_JUAN.md). Evidencia (CSV, HTML, logs y `hpa_escalado.log`) en `resultados_juan_k8s/`.

| Escenario | Errores antes → después | req/s antes → después | P95 antes → después |
| :--- | :--- | :--- | :--- |
| Carga normal (30 u) | 0.00 % → 0.00 % | 37.9 → 37.1 | 48 ms → **96 ms** (✅ < 2 s) |
| Carga pico (100 u) | 0.00 % → 0.00 % | 66.2 → **94.0** (+42 %) | 1200 ms → **890 ms** (-26 %, ✅) |
| Estrés (200 u) | 4.73 % → **0.00 %** (-100 %) | 49.8 → 39.2 | 16 s → **14 s** (-12 %) |

**Hallazgos**

1. **Cero errores en toda la corrida optimizada en Kubernetes (`0.00 %` en los 3 escenarios):** en la línea base con 1 réplica, el escenario de estrés registró `4.73 %` de fallos por saturación; con HPA y múltiples réplicas se eliminaron por completo.
2. **Escalado automático comprobado (`hpa_escalado.log`):** durante la carga de estrés el HPA escaló `api-gateway` (`2 → 5`), `inventario-service` (`2 → 5`) y `ventas-service` (`2 → 3`).
3. **Cumplimiento de `RNF06` (`P95 < 2 s`):** todas las 15 pruebas (`PR01`–`PR15`) cumplieron en **carga normal** (`37`–`250 ms`) y en **carga pico** (`270`–`1600 ms`), aumentando el throughput en pico en **+42 %** (`66.2 → 94.0 req/s`).
4. **Cuello de botella compartido en estrés (200 u en 1 nodo):** en estrés los 200 inicios de sesión simultáneos con `scrypt` consumen CPU del mismo nodo de 4 núcleos compartidos mientras el HPA tarda ~30–60 s en levantar los pods adicionales.
