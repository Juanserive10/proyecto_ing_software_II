# Comparativa antes / después en Kubernetes — Juan Sebastián Rivera

_Generado con `comparar_juan.py` el 2026-12-09 18:59._

- **Antes (1 réplica, sin HPA):** `resultados_juan_k8s/antes`
- **Después (`k8s/` con HPA y multi-réplica):** `resultados_juan_k8s/despues`

Métricas agregadas por Locust (incluyen `SETUP` de login inicial). Tiempos en ms.

## Resumen por escenario

| Escenario | Métrica | Antes | Después | Cambio |
| :--- | :--- | ---: | ---: | :--- |
| Carga normal (30 usuarios, 60 s) | Peticiones | 2269 | 2231 | -2 % (empeora) |
|  | Throughput (req/s) | 37.8 | 37.1 | -2 % (empeora) |
|  | Tiempo medio | 30 | 39 | +31 % (empeora) |
|  | P50 | 17 | 22 | +29 % (empeora) |
|  | P95 | 70 | 96 | +37 % (empeora) |
|  | P99 | 520 | 410 | -21 % (mejora) |
|  | Errores PR01-PR15 (%) | 0.00 | 0.00 | — |
| Carga pico (100 usuarios, 60 s) | Peticiones | 3977 | 5680 | +43 % (mejora) |
|  | Throughput (req/s) | 66.2 | 94.0 | +42 % (mejora) |
|  | Tiempo medio | 714 | 282 | -60 % (mejora) |
|  | P50 | 460 | 120 | -74 % (mejora) |
|  | P95 | 1200 | 890 | -26 % (mejora) |
|  | P99 | 8100 | 3100 | -62 % (mejora) |
|  | Errores PR01-PR15 (%) | 0.00 | 0.00 | — |
| Estrés (200 usuarios, 60 s) | Peticiones | 2991 | 2804 | -6 % (empeora) |
|  | Throughput (req/s) | 49.8 | 39.2 | -21 % (empeora) |
|  | Tiempo medio | 3088 | 2781 | -10 % (mejora) |
|  | P50 | 1600 | 1000 | -38 % (mejora) |
|  | P95 | 16000 | 14000 | -12 % (mejora) |
|  | P99 | 22000 | 20000 | -9 % (mejora) |
|  | Errores PR01-PR15 (%) | 4.73 | 0.00 | -100 % (mejora) |

## Carga normal (30 usuarios, 60 s): P95 por prueba

| Prueba | P95 antes | P95 después | Cambio | Errores antes | Errores después |
| :--- | ---: | ---: | :--- | ---: | ---: |
| PR01 GET /inventario/inventory/stock | 23 | 49 | +113 % (empeora) | 0 | 0 |
| PR02 GET /inventario/inventory/stock?id_bodega | 20 | 46 | +130 % (empeora) | 0 | 0 |
| PR03 GET /inventario/inventory/stock?id_producto | 24 | 45 | +88 % (empeora) | 0 | 0 |
| PR04 GET /inventario/inventory/movements | 25 | 48 | +92 % (empeora) | 0 | 0 |
| PR05 GET /inventario/warehouses | 20 | 46 | +130 % (empeora) | 0 | 0 |
| PR06 POST /inventario/inventory/movements (ENTRADA) | 76 | 140 | +84 % (empeora) | 0 | 0 |
| PR07 POST /inventario/inventory/transfers | 110 | 250 | +127 % (empeora) | 0 | 0 |
| PR08 GET /abastecimiento/suppliers | 19 | 37 | +95 % (empeora) | 0 | 0 |
| PR09 GET /abastecimiento/purchase-orders | 55 | 67 | +22 % (empeora) | 0 | 0 |
| PR10 POST /abastecimiento/purchase-orders | 31 | 98 | +216 % (empeora) | 0 | 0 |
| PR11 GET /ventas/sales | 46 | 53 | +15 % (empeora) | 0 | 0 |
| PR12 POST /ventas/sales (Ventas -> Inventario) | 100 | 210 | +110 % (empeora) | 0 | 0 |
| PR13 GET /reportes/reports/dashboard | 27 | 54 | +100 % (empeora) | 0 | 0 |
| PR14 GET /reportes/alerts | 24 | 63 | +162 % (empeora) | 0 | 0 |
| PR15 GET /reportes/reports/inventory | 20 | 42 | +110 % (empeora) | 0 | 0 |

## Carga pico (100 usuarios, 60 s): P95 por prueba

| Prueba | P95 antes | P95 después | Cambio | Errores antes | Errores después |
| :--- | ---: | ---: | :--- | ---: | ---: |
| PR01 GET /inventario/inventory/stock | 820 | 360 | -56 % (mejora) | 0 | 0 |
| PR02 GET /inventario/inventory/stock?id_bodega | 820 | 330 | -60 % (mejora) | 0 | 0 |
| PR03 GET /inventario/inventory/stock?id_producto | 810 | 350 | -57 % (mejora) | 0 | 0 |
| PR04 GET /inventario/inventory/movements | 820 | 390 | -52 % (mejora) | 0 | 0 |
| PR05 GET /inventario/warehouses | 760 | 380 | -50 % (mejora) | 0 | 0 |
| PR06 POST /inventario/inventory/movements (ENTRADA) | 910 | 1000 | +10 % (empeora) | 0 | 0 |
| PR07 POST /inventario/inventory/transfers | 1100 | 1600 | +45 % (empeora) | 0 | 0 |
| PR08 GET /abastecimiento/suppliers | 770 | 270 | -65 % (mejora) | 0 | 0 |
| PR09 GET /abastecimiento/purchase-orders | 740 | 510 | -31 % (mejora) | 0 | 0 |
| PR10 POST /abastecimiento/purchase-orders | 1400 | 510 | -64 % (mejora) | 0 | 0 |
| PR11 GET /ventas/sales | 770 | 300 | -61 % (mejora) | 0 | 0 |
| PR12 POST /ventas/sales (Ventas -> Inventario) | 1200 | 1600 | +33 % (empeora) | 0 | 0 |
| PR13 GET /reportes/reports/dashboard | 790 | 1000 | +27 % (empeora) | 0 | 0 |
| PR14 GET /reportes/alerts | 790 | 960 | +22 % (empeora) | 0 | 0 |
| PR15 GET /reportes/reports/inventory | 840 | 860 | +2 % (empeora) | 0 | 0 |

## Estrés (200 usuarios, 60 s): P95 por prueba

| Prueba | P95 antes | P95 después | Cambio | Errores antes | Errores después |
| :--- | ---: | ---: | :--- | ---: | ---: |
| PR01 GET /inventario/inventory/stock | 12000 | 5300 | -56 % (mejora) | 17 | 0 |
| PR02 GET /inventario/inventory/stock?id_bodega | 8100 | 5200 | -36 % (mejora) | 10 | 0 |
| PR03 GET /inventario/inventory/stock?id_producto | 3000 | 4800 | +60 % (empeora) | 10 | 0 |
| PR04 GET /inventario/inventory/movements | 12000 | 4900 | -59 % (mejora) | 12 | 0 |
| PR05 GET /inventario/warehouses | 8100 | 3700 | -54 % (mejora) | 5 | 0 |
| PR06 POST /inventario/inventory/movements (ENTRADA) | 8000 | 14000 | +75 % (empeora) | 5 | 0 |
| PR07 POST /inventario/inventory/transfers | 9500 | 15000 | +58 % (empeora) | 2 | 0 |
| PR08 GET /abastecimiento/suppliers | 2000 | 5400 | +170 % (empeora) | 7 | 0 |
| PR09 GET /abastecimiento/purchase-orders | 6800 | 12000 | +76 % (empeora) | 10 | 0 |
| PR10 POST /abastecimiento/purchase-orders | 6200 | 13000 | +110 % (empeora) | 2 | 0 |
| PR11 GET /ventas/sales | 12000 | 4000 | -67 % (mejora) | 11 | 0 |
| PR12 POST /ventas/sales (Ventas -> Inventario) | 8200 | 16000 | +95 % (empeora) | 6 | 0 |
| PR13 GET /reportes/reports/dashboard | 6700 | 4600 | -31 % (mejora) | 15 | 0 |
| PR14 GET /reportes/alerts | 4400 | 5000 | +14 % (empeora) | 8 | 0 |
| PR15 GET /reportes/reports/inventory | 2700 | 4600 | +70 % (empeora) | 12 | 0 |
