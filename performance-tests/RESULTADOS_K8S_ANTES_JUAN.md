# Resultados de las 15 pruebas de rendimiento — Juan Sebastián Rivera

_Generado con `resumen_juan.py` el 2026-12-09 18:59. Todas las peticiones pasaron por el API Gateway (`http://192.168.58.2/api`)._

Criterio: ✅ si P95 < 2000 ms y error < 1 % (RNF06). Tiempos en ms.

## Resumen por escenario

| Escenario | Peticiones | Errores | Media | P50 | P95 | P99 | Máx | req/s |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Carga normal — 30 usuarios, ramp-up 5 u/s, 60 s | 2269 | 0 (0.00 %) | 30 | 17 | 70 | 520 | 649 | 37.79 |
| Carga pico — 100 usuarios, ramp-up 15 u/s, 60 s | 3977 | 0 (0.00 %) | 714 | 460 | 1200 | 8100 | 12925 | 66.19 |
| Estrés — 200 usuarios, ramp-up 30 u/s, 60 s | 2991 | 141 (4.71 %) | 3088 | 1600 | 16000 | 22000 | 25593 | 49.80 |

## Carga normal — 30 usuarios, ramp-up 5 u/s, 60 s

Reporte interactivo: [`resultados_juan_k8s/antes/normal.html`](resultados_juan_k8s/antes/normal.html)

| Prueba | Peticiones | Errores | Media | P50 | P95 | P99 | Máx | req/s | RNF06 |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| PR01 GET /inventario/inventory/stock | 237 | 0 (0.00 %) | 17 | 15 | 23 | 40 | 64 | 3.95 | ✅ |
| PR02 GET /inventario/inventory/stock?id_bodega | 235 | 0 (0.00 %) | 16 | 15 | 20 | 29 | 45 | 3.91 | ✅ |
| PR03 GET /inventario/inventory/stock?id_producto | 230 | 0 (0.00 %) | 16 | 15 | 24 | 43 | 49 | 3.83 | ✅ |
| PR04 GET /inventario/inventory/movements | 184 | 0 (0.00 %) | 19 | 18 | 25 | 42 | 48 | 3.06 | ✅ |
| PR05 GET /inventario/warehouses | 140 | 0 (0.00 %) | 15 | 13 | 20 | 44 | 61 | 2.33 | ✅ |
| PR06 POST /inventario/inventory/movements (ENTRADA) | 77 | 0 (0.00 %) | 48 | 44 | 76 | 110 | 108 | 1.28 | ✅ |
| PR07 POST /inventario/inventory/transfers | 39 | 0 (0.00 %) | 76 | 69 | 110 | 130 | 133 | 0.65 | ✅ |
| PR08 GET /abastecimiento/suppliers | 133 | 0 (0.00 %) | 13 | 12 | 19 | 37 | 42 | 2.22 | ✅ |
| PR09 GET /abastecimiento/purchase-orders | 120 | 0 (0.00 %) | 28 | 24 | 55 | 100 | 108 | 2.00 | ✅ |
| PR10 POST /abastecimiento/purchase-orders | 40 | 0 (0.00 %) | 25 | 24 | 31 | 48 | 48 | 0.67 | ✅ |
| PR11 GET /ventas/sales | 160 | 0 (0.00 %) | 28 | 26 | 46 | 68 | 73 | 2.66 | ✅ |
| PR12 POST /ventas/sales (Ventas -> Inventario) | 82 | 0 (0.00 %) | 79 | 75 | 100 | 150 | 150 | 1.37 | ✅ |
| PR13 GET /reportes/reports/dashboard | 222 | 0 (0.00 %) | 19 | 18 | 27 | 44 | 61 | 3.70 | ✅ |
| PR14 GET /reportes/alerts | 175 | 0 (0.00 %) | 17 | 16 | 24 | 41 | 50 | 2.91 | ✅ |
| PR15 GET /reportes/reports/inventory | 165 | 0 (0.00 %) | 15 | 14 | 20 | 37 | 42 | 2.75 | ✅ |

## Carga pico — 100 usuarios, ramp-up 15 u/s, 60 s

Reporte interactivo: [`resultados_juan_k8s/antes/pico.html`](resultados_juan_k8s/antes/pico.html)

| Prueba | Peticiones | Errores | Media | P50 | P95 | P99 | Máx | req/s | RNF06 |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| PR01 GET /inventario/inventory/stock | 456 | 0 (0.00 %) | 542 | 430 | 820 | 4300 | 6347 | 7.59 | ✅ |
| PR02 GET /inventario/inventory/stock?id_bodega | 385 | 0 (0.00 %) | 561 | 450 | 820 | 5400 | 6595 | 6.41 | ✅ |
| PR03 GET /inventario/inventory/stock?id_producto | 356 | 0 (0.00 %) | 550 | 460 | 810 | 4700 | 6648 | 5.93 | ✅ |
| PR04 GET /inventario/inventory/movements | 308 | 0 (0.00 %) | 550 | 470 | 820 | 3600 | 6180 | 5.13 | ✅ |
| PR05 GET /inventario/warehouses | 210 | 0 (0.00 %) | 573 | 450 | 760 | 6200 | 6627 | 3.50 | ✅ |
| PR06 POST /inventario/inventory/movements (ENTRADA) | 132 | 0 (0.00 %) | 558 | 470 | 910 | 4800 | 5617 | 2.20 | ✅ |
| PR07 POST /inventario/inventory/transfers | 94 | 0 (0.00 %) | 660 | 500 | 1100 | 5500 | 5496 | 1.56 | ✅ |
| PR08 GET /abastecimiento/suppliers | 230 | 0 (0.00 %) | 553 | 470 | 770 | 5300 | 5955 | 3.83 | ✅ |
| PR09 GET /abastecimiento/purchase-orders | 221 | 0 (0.00 %) | 502 | 430 | 740 | 4500 | 5566 | 3.68 | ✅ |
| PR10 POST /abastecimiento/purchase-orders | 77 | 0 (0.00 %) | 546 | 450 | 1400 | 3800 | 3768 | 1.28 | ✅ |
| PR11 GET /ventas/sales | 311 | 0 (0.00 %) | 535 | 430 | 770 | 6100 | 6909 | 5.18 | ✅ |
| PR12 POST /ventas/sales (Ventas -> Inventario) | 130 | 0 (0.00 %) | 641 | 500 | 1200 | 4400 | 4525 | 2.16 | ✅ |
| PR13 GET /reportes/reports/dashboard | 373 | 0 (0.00 %) | 564 | 460 | 790 | 4700 | 6910 | 6.21 | ✅ |
| PR14 GET /reportes/alerts | 288 | 0 (0.00 %) | 503 | 440 | 790 | 3900 | 5811 | 4.79 | ✅ |
| PR15 GET /reportes/reports/inventory | 306 | 0 (0.00 %) | 571 | 450 | 840 | 5400 | 6897 | 5.09 | ✅ |

## Estrés — 200 usuarios, ramp-up 30 u/s, 60 s

Reporte interactivo: [`resultados_juan_k8s/antes/estres.html`](resultados_juan_k8s/antes/estres.html)

| Prueba | Peticiones | Errores | Media | P50 | P95 | P99 | Máx | req/s | RNF06 |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| PR01 GET /inventario/inventory/stock | 297 | 17 (5.72 %) | 2528 | 1600 | 12000 | 20000 | 20938 | 4.94 | ⚠️ |
| PR02 GET /inventario/inventory/stock?id_bodega | 279 | 10 (3.58 %) | 2431 | 1600 | 8100 | 16000 | 19706 | 4.65 | ⚠️ |
| PR03 GET /inventario/inventory/stock?id_producto | 274 | 10 (3.65 %) | 2106 | 1600 | 3000 | 19000 | 19716 | 4.56 | ⚠️ |
| PR04 GET /inventario/inventory/movements | 213 | 12 (5.63 %) | 2531 | 1600 | 12000 | 19000 | 19564 | 3.55 | ⚠️ |
| PR05 GET /inventario/warehouses | 159 | 5 (3.14 %) | 2294 | 1600 | 8100 | 16000 | 18005 | 2.65 | ⚠️ |
| PR06 POST /inventario/inventory/movements (ENTRADA) | 125 | 5 (4.00 %) | 2251 | 1600 | 8000 | 18000 | 20221 | 2.08 | ⚠️ |
| PR07 POST /inventario/inventory/transfers | 52 | 2 (3.85 %) | 2297 | 1700 | 9500 | 15000 | 14823 | 0.87 | ⚠️ |
| PR08 GET /abastecimiento/suppliers | 146 | 7 (4.79 %) | 1948 | 1700 | 2000 | 16000 | 16547 | 2.43 | ⚠️ |
| PR09 GET /abastecimiento/purchase-orders | 164 | 10 (6.10 %) | 2323 | 1700 | 6800 | 20000 | 19703 | 2.73 | ⚠️ |
| PR10 POST /abastecimiento/purchase-orders | 60 | 2 (3.33 %) | 2121 | 1700 | 6200 | 14000 | 14486 | 1.00 | ⚠️ |
| PR11 GET /ventas/sales | 220 | 11 (5.00 %) | 2465 | 1600 | 12000 | 20000 | 21001 | 3.66 | ⚠️ |
| PR12 POST /ventas/sales (Ventas -> Inventario) | 104 | 6 (5.77 %) | 2363 | 1700 | 8200 | 16000 | 16502 | 1.73 | ⚠️ |
| PR13 GET /reportes/reports/dashboard | 275 | 15 (5.45 %) | 2277 | 1600 | 6700 | 19000 | 20280 | 4.58 | ⚠️ |
| PR14 GET /reportes/alerts | 222 | 8 (3.60 %) | 2124 | 1600 | 4400 | 16000 | 20777 | 3.70 | ⚠️ |
| PR15 GET /reportes/reports/inventory | 201 | 12 (5.97 %) | 2157 | 1600 | 2700 | 19000 | 20177 | 3.35 | ⚠️ |

**Errores registrados:**

| Prueba | Error | Ocurrencias |
| :--- | :--- | ---: |
| PR10 POST /abastecimiento/purchase-orders | CatchResponseError('esperado (201,), recibido 401') | 2 |
| PR02 GET /inventario/inventory/stock?id_bodega | CatchResponseError('esperado (200,), recibido 401') | 10 |
| PR14 GET /reportes/alerts | CatchResponseError('esperado (200,), recibido 401') | 8 |
| PR01 GET /inventario/inventory/stock | CatchResponseError('esperado (200,), recibido 401') | 17 |
| PR07 POST /inventario/inventory/transfers | CatchResponseError('esperado (201, 409), recibido 401') | 2 |
| PR13 GET /reportes/reports/dashboard | CatchResponseError('esperado (200,), recibido 401') | 15 |
| PR11 GET /ventas/sales | CatchResponseError('esperado (200,), recibido 401') | 11 |
| PR09 GET /abastecimiento/purchase-orders | CatchResponseError('esperado (200,), recibido 401') | 10 |
| PR15 GET /reportes/reports/inventory | CatchResponseError('esperado (200,), recibido 401') | 12 |
| PR05 GET /inventario/warehouses | CatchResponseError('esperado (200,), recibido 401') | 5 |
| PR06 POST /inventario/inventory/movements (ENTRADA) | CatchResponseError('esperado (201,), recibido 401') | 5 |
| PR08 GET /abastecimiento/suppliers | CatchResponseError('esperado (200,), recibido 401') | 7 |
| PR03 GET /inventario/inventory/stock?id_producto | CatchResponseError('esperado (200,), recibido 401') | 10 |
| SETUP login inicial | CatchResponseError('Login inicial falló: 503') | 9 |
| PR04 GET /inventario/inventory/movements | CatchResponseError('esperado (200,), recibido 401') | 12 |
| PR12 POST /ventas/sales (Ventas -> Inventario) | CatchResponseError('esperado (201, 409), recibido 401') | 6 |
