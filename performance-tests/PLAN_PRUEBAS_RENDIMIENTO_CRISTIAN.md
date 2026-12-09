# Plan de 15 Pruebas de Rendimiento — Cristian Bermúdez (RNF11)

- **Herramienta:** Locust 2.37 (imagen oficial `locustio/locust`), archivo [`locustfile_cristian.py`](locustfile_cristian.py).
- **Punto de entrada:** **todas** las peticiones van al API Gateway Laravel (`http://localhost:8000/api/...`). Ninguna prueba llama directo a `:5001`/`:5002`; además, esos puertos ya no se publican en el host.
- **Microservicios bajo prueba:** `usuarios-service` (PC01–PC08) y `catalogo-service` (PC09–PC15).
- **Criterio de aceptación (RNF06):** P95 `< 2000 ms` en consultas y tasa de error `< 1 %` en carga normal y pico.
- **Métricas:** tiempo de respuesta (media, mediana, P95, P99, máx.), throughput (req/s) y tasa de error (%). Cada prueba valida el código HTTP esperado y, cuando aplica, el contenido de la respuesta (`catch_response`).

## Escenarios de carga

| Escenario | Tipo de prueba | Perfil (`SCENARIO=`) | Objetivo |
| :--- | :--- | :--- | :--- |
| `normal` | Carga | 30 usuarios, 5 u/s, 60 s | Línea base de operación diaria |
| `pico` | Carga pico | 100 usuarios, 15 u/s, 60 s | Hora punta de ventas |
| `estres` | Estrés por escalones | 50 → 100 → 200 → 300 usuarios, 120 s | Encontrar el punto de saturación |
| `spike` | Picos repentinos | 20 → 250 → 20 usuarios, 75 s | Reacción y recuperación ante un pico brusco |
| `resistencia` | Resistencia (soak corto) | 40 usuarios sostenidos, 180 s | Estabilidad: sin degradación ni fugas |

Cada escenario ejecuta las 15 pruebas a la vez, con pesos (`@task(n)`) que reproducen el uso real: más consultas al catálogo que registros.

## Las 15 pruebas

| ID | Servicio | Endpoint (vía Gateway) | Método | Qué valida | Objetivo P95 |
| :--- | :--- | :--- | :---: | :--- | :--- |
| PC01 | Usuarios | `/api/usuarios/auth/login` | POST | Login válido, devuelve `access_token` | < 1000 ms |
| PC02 | Usuarios | `/api/usuarios/auth/login` (clave errónea) | POST | Responde **401** de forma estable bajo carga | < 1000 ms |
| PC03 | Usuarios | `/api/usuarios/auth/register` | POST | Alta de usuario con correo único (**201**) | < 1500 ms |
| PC04 | Usuarios | `/api/usuarios/auth/verify` | POST | Token válido (`valid: true`) | < 300 ms |
| PC05 | Usuarios | `/api/usuarios/users` | GET | Listado de usuarios no vacío | < 500 ms |
| PC06 | Usuarios | `/api/usuarios/auth/me` | GET | Perfil del usuario autenticado | < 300 ms |
| PC07 | Usuarios | `/api/usuarios/roles` | GET | Los 3 roles del sistema | < 300 ms |
| PC08 | Gateway / Usuarios | `/api/usuarios/users` **sin JWT** | GET | El Gateway corta con **401** sin llegar al servicio | < 100 ms |
| PC09 | Catálogo | `/api/catalogo/products` | GET | Listado completo de productos | < 500 ms |
| PC10 | Catálogo | `/api/catalogo/products?q=` | GET | Búsqueda por texto (nombre/código/descr.) | < 500 ms |
| PC11 | Catálogo | `/api/catalogo/products?id_categoria=` | GET | Filtro por categoría | < 500 ms |
| PC12 | Catálogo | `/api/catalogo/products?q=&id_categoria=&activo=` | GET | Filtro combinado | < 500 ms |
| PC13 | Catálogo | `/api/catalogo/categories` | GET | Listado de categorías | < 300 ms |
| PC14 | Catálogo | `/api/catalogo/products/{id}` | GET | Detalle coincide con el id pedido | < 300 ms |
| PC15 | Catálogo | Flujo POS: categorías → filtro → detalle | GET ×3 | Recorrido completo del vendedor | < 500 ms por paso |

Las filas `SETUP ...` del reporte (login inicial y carga de ids de cada usuario virtual) son preparación y no forman parte de las 15 pruebas.

## Ejecución

```bash
docker compose up -d --build                      # stack completo con el Gateway
./performance-tests/run_cristian.sh               # los 5 escenarios
./performance-tests/run_cristian.sh normal pico   # o solo algunos
python3 performance-tests/resumen_cristian.py     # regenera RESULTADOS_CRISTIAN.md
```

La evidencia de cada escenario queda en `performance-tests/resultados_cristian/`: `<escenario>_stats.csv`, `_stats_history.csv`, `_failures.csv`, `_exceptions.csv`, el reporte `.html` interactivo y el log `.log` de consola.

## Análisis de resultados (22-nov-2026)

Tablas completas en [`RESULTADOS_CRISTIAN.md`](RESULTADOS_CRISTIAN.md) (actualizado tras corregir `SEARCH_TERMS` al catálogo real de ferretería y aumentar `usuarios-service` a `--workers 4`). Entorno: Docker Compose en un portátil de 16 hilos, con Locust en la misma máquina.

| Escenario | Peticiones | Errores | P50 | P95 | req/s | ¿Cumple RNF06? |
| :--- | ---: | ---: | ---: | ---: | ---: | :---: |
| Carga normal (30 u) | 1 935 | 0 % | 12 ms | 120 ms | 32.22 | ✅ |
| Carga pico (100 u) | 6 293 | 0 % | 14 ms | 130 ms | 104.81 | ✅ |
| Estrés (hasta 300 u) | 16 275 | 0 % | 120 ms | 1 000 ms | 135.26 | ✅ |
| Spike (20→250→20 u) | 5 699 | 0 % | 190 ms | 2 600 ms* | 75.80 | ⚠️ agregado por SETUP (todas PC01–PC15 ✅) |
| Resistencia (40 u, 3 min) | 7 519 | 0 % | 12 ms | 110 ms | 41.70 | ✅ |

\* El P95 agregado del spike incluye las filas `SETUP login inicial` de los 230 usuarios que entran casi a la vez. Por prueba (`PC01–PC15`), el P95 se mantiene entre **360 y 1 000 ms** (todas cumplen `< 2000 ms`).

**Hallazgos**

1. **Ninguna petición falló** en los 5 escenarios (37 721 peticiones totales). El Gateway nunca devolvió 5xx y siempre rechazó con 401 las peticiones sin JWT (`PC08`).
2. **El costo del Gateway es bajo.** Con carga normal, `PC08` (que el Gateway responde sin llamar al microservicio) tarda unos 5 ms. Las consultas de catálogo que sí pasan al servicio están entre 11 y 18 ms.
3. **Subir `usuarios-service` a 4 workers de gunicorn mejoró claramente el comportamiento bajo carga.** En estrés (hasta 300 usuarios), el P95 agregado bajó a **1 000 ms** y el P95 de `PC01–PC03` quedó en **1 100–1 200 ms**.
4. **Recuperación tras el pico y resistencia estable.** En resistencia (3 minutos) el P95 se mantuvo en **110 ms** sin degradación ni fugas.

**Optimizaciones adicionales propuestas (para validar en la entrega final)**

- Escalar `usuarios-service` horizontalmente o usar workers asíncronos/híbridos si los logins simultáneos superan los 250 usuarios en ráfaga.
- Mantener `JWT_VERIFY_MODE=local` en el Gateway para no añadir carga a `usuarios-service` en cada consulta.
- Servir el Gateway con un runtime persistente (Laravel Octane / FrankenPHP) o ajustar `pm.max_children` si aumenta la concurrencia de otros servicios.

## Entrega 4: resultados finales en Kubernetes y comparativa antes/después (08-dic-2026)

Las mismas 15 pruebas se ejecutaron contra el clúster de Kubernetes (minikube, perfil `andina`, 4 CPU / 7 GB, Calico). Entraron **por el Ingress** (`http://<ip-minikube>/api/...`) → API Gateway → usuarios/catálogo. Locust corrió en el mismo equipo.

| Configuración | Réplicas (gateway / usuarios / catálogo) | HPA | gunicorn | Sondas de salud |
| :--- | :--- | :---: | :--- | :--- |
| **Antes** (línea base) | 1 / 1 / 1 | No | 4 y 2 workers síncronos | Tiempo límite por defecto (1 s) |
| **Después** (optimizada, la de `k8s/`) | 2→6 / 2→5 / 2→5 | Sí, 70 % de CPU | + `--threads 4` por worker | readiness 3 s, liveness 5 s × 6 intentos |

Tablas completas en [`COMPARATIVA_K8S_CRISTIAN.md`](COMPARATIVA_K8S_CRISTIAN.md), [`RESULTADOS_K8S_ANTES_CRISTIAN.md`](RESULTADOS_K8S_ANTES_CRISTIAN.md) y [`RESULTADOS_K8S_DESPUES_CRISTIAN.md`](RESULTADOS_K8S_DESPUES_CRISTIAN.md). La evidencia (CSV, HTML, logs y la traza del HPA en `despues/hpa_escalado.log`) está en `resultados_cristian_k8s/`.

| Escenario | Errores antes → después | req/s antes → después | P95 antes → después |
| :--- | :--- | :--- | :--- |
| Carga normal (30 u) | 0 % → 0 % | 28,2 → 31,2 | 920 ms → **120 ms** |
| Carga pico (100 u) | 14,7 % → **0 %** | 24,0 → 46,9 | 8,9 s → 6,6 s |
| Estrés (50→300 u) | 74,8 % → **0 %** | 61,5 → **115,2** | 8,6 s → 2,9 s |
| Spike (20→250→20 u) | 77,0 % → **0 %** | 12,5 → 46,3 | 21 s → 8,3 s |

**Hallazgos**

1. **La causa de los errores de la línea base fue de disponibilidad, no de código.** Con una sola réplica saturada, `/health` no respondía en 1 s: Kubernetes sacaba el pod del Service (readiness) y luego lo reiniciaba (liveness). Durante esos segundos el Ingress respondía **503 Service Temporarily Unavailable** a todo. En la línea base el gateway se reinició 1 vez y usuarios-service 2.
2. **Ajustar las sondas y tener varias réplicas eliminó los errores**: 0 de unas 22 000 peticiones fallaron en la configuración optimizada y ningún pod se reinició.
3. **El HPA escaló durante la carga** (traza en `hpa_escalado.log`): el gateway pasó de 2 a 6 réplicas, usuarios-service de 2 a 5 y catálogo de 2 a 3. El throughput en estrés casi se duplicó (×1,87).
4. **La mediana (P50) "empeora" en estrés y spike solo en apariencia.** En la línea base el 72–77 % de las respuestas eran 503 inmediatos del Ingress (1–10 ms), que bajaban la mediana. En la versión optimizada todas las peticiones se atienden de verdad.
5. **Por prueba, el catálogo cumple RNF06 incluso en estrés** (P95 entre 0,98 y 1,4 s en PC09–PC15). Login y registro (PC01–PC03) siguen en unos 6 s de P95 bajo estrés, porque el hash de contraseñas consume CPU y el nodo solo tiene 4 núcleos compartidos por todos los pods.
6. **El P95 del pico y del spike sigue por encima de 2 s**, por el tiempo de reacción del HPA: tarda entre 30 y 60 s en medir la CPU y arrancar pods nuevos, y el pico llega antes. En el estrés por escalones, donde la carga sube gradualmente, el P95 baja a 2,9 s.

**Siguientes optimizaciones posibles**

- Un `minReplicas` mayor en horario de ventas (pre-escalado), o escalar con métricas de peticiones por segundo en lugar de CPU.
- Un nodo con más CPU, o separar usuarios-service a su propio nodo: el hash de contraseñas es el límite.
- Tokens de mayor duración o refresh tokens, para reducir la frecuencia de login.
