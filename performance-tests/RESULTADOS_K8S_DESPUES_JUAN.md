# Resultados de las 15 pruebas de rendimiento — Juan Sebastián Rivera

_Generado con `resumen_juan.py` el 2026-12-09 18:55. Todas las peticiones pasaron por el API Gateway (`http://192.168.58.2/api`)._

Criterio: ✅ si P95 < 2000 ms y error < 1 % (RNF06). Tiempos en ms.

## Resumen por escenario

| Escenario | Peticiones | Errores | Media | P50 | P95 | P99 | Máx | req/s |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Carga normal — 30 usuarios, ramp-up 5 u/s, 60 s | 2231 | 0 (0.00 %) | 39 | 22 | 96 | 410 | 709 | 37.12 |
| Carga pico — 100 usuarios, ramp-up 15 u/s, 60 s | 5680 | 0 (0.00 %) | 282 | 120 | 890 | 3100 | 8344 | 93.97 |
| Estrés — 200 usuarios, ramp-up 30 u/s, 60 s | 2804 | 0 (0.00 %) | 2781 | 1000 | 14000 | 20000 | 24153 | 39.21 |

## Carga normal — 30 usuarios, ramp-up 5 u/s, 60 s

Reporte interactivo: [`resultados_juan_k8s/despues/normal.html`](resultados_juan_k8s/despues/normal.html)

| Prueba | Peticiones | Errores | Media | P50 | P95 | P99 | Máx | req/s | RNF06 |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| PR01 GET /inventario/inventory/stock | 260 | 0 (0.00 %) | 25 | 19 | 49 | 62 | 65 | 4.33 | ✅ |
| PR02 GET /inventario/inventory/stock?id_bodega | 202 | 0 (0.00 %) | 24 | 18 | 46 | 72 | 80 | 3.36 | ✅ |
| PR03 GET /inventario/inventory/stock?id_producto | 218 | 0 (0.00 %) | 23 | 18 | 45 | 59 | 69 | 3.63 | ✅ |
| PR04 GET /inventario/inventory/movements | 178 | 0 (0.00 %) | 26 | 21 | 48 | 63 | 82 | 2.96 | ✅ |
| PR05 GET /inventario/warehouses | 142 | 0 (0.00 %) | 23 | 17 | 46 | 76 | 142 | 2.36 | ✅ |
| PR06 POST /inventario/inventory/movements (ENTRADA) | 105 | 0 (0.00 %) | 65 | 52 | 140 | 160 | 185 | 1.75 | ✅ |
| PR07 POST /inventario/inventory/transfers | 39 | 0 (0.00 %) | 118 | 88 | 250 | 250 | 255 | 0.65 | ✅ |
| PR08 GET /abastecimiento/suppliers | 133 | 0 (0.00 %) | 19 | 14 | 37 | 44 | 52 | 2.21 | ✅ |
| PR09 GET /abastecimiento/purchase-orders | 123 | 0 (0.00 %) | 36 | 25 | 67 | 190 | 214 | 2.05 | ✅ |
| PR10 POST /abastecimiento/purchase-orders | 45 | 0 (0.00 %) | 42 | 30 | 98 | 130 | 127 | 0.75 | ✅ |
| PR11 GET /ventas/sales | 160 | 0 (0.00 %) | 31 | 24 | 53 | 88 | 153 | 2.66 | ✅ |
| PR12 POST /ventas/sales (Ventas -> Inventario) | 72 | 0 (0.00 %) | 114 | 94 | 210 | 250 | 254 | 1.20 | ✅ |
| PR13 GET /reportes/reports/dashboard | 210 | 0 (0.00 %) | 29 | 21 | 54 | 75 | 267 | 3.49 | ✅ |
| PR14 GET /reportes/alerts | 164 | 0 (0.00 %) | 29 | 20 | 63 | 160 | 167 | 2.73 | ✅ |
| PR15 GET /reportes/reports/inventory | 150 | 0 (0.00 %) | 24 | 17 | 42 | 78 | 250 | 2.50 | ✅ |

## Carga pico — 100 usuarios, ramp-up 15 u/s, 60 s

Reporte interactivo: [`resultados_juan_k8s/despues/pico.html`](resultados_juan_k8s/despues/pico.html)

| Prueba | Peticiones | Errores | Media | P50 | P95 | P99 | Máx | req/s | RNF06 |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| PR01 GET /inventario/inventory/stock | 627 | 0 (0.00 %) | 127 | 84 | 360 | 720 | 1034 | 10.37 | ✅ |
| PR02 GET /inventario/inventory/stock?id_bodega | 542 | 0 (0.00 %) | 119 | 79 | 330 | 660 | 910 | 8.97 | ✅ |
| PR03 GET /inventario/inventory/stock?id_producto | 553 | 0 (0.00 %) | 116 | 75 | 350 | 690 | 881 | 9.15 | ✅ |
| PR04 GET /inventario/inventory/movements | 440 | 0 (0.00 %) | 127 | 89 | 390 | 690 | 848 | 7.28 | ✅ |
| PR05 GET /inventario/warehouses | 325 | 0 (0.00 %) | 119 | 63 | 380 | 760 | 881 | 5.38 | ✅ |
| PR06 POST /inventario/inventory/movements (ENTRADA) | 204 | 0 (0.00 %) | 349 | 230 | 1000 | 1500 | 1794 | 3.37 | ✅ |
| PR07 POST /inventario/inventory/transfers | 104 | 0 (0.00 %) | 560 | 420 | 1600 | 1900 | 2301 | 1.72 | ✅ |
| PR08 GET /abastecimiento/suppliers | 323 | 0 (0.00 %) | 102 | 76 | 270 | 440 | 868 | 5.34 | ✅ |
| PR09 GET /abastecimiento/purchase-orders | 327 | 0 (0.00 %) | 171 | 120 | 510 | 690 | 777 | 5.41 | ✅ |
| PR10 POST /abastecimiento/purchase-orders | 87 | 0 (0.00 %) | 190 | 130 | 510 | 990 | 985 | 1.44 | ✅ |
| PR11 GET /ventas/sales | 447 | 0 (0.00 %) | 119 | 90 | 300 | 510 | 765 | 7.40 | ✅ |
| PR12 POST /ventas/sales (Ventas -> Inventario) | 188 | 0 (0.00 %) | 515 | 400 | 1600 | 2100 | 2613 | 3.11 | ✅ |
| PR13 GET /reportes/reports/dashboard | 575 | 0 (0.00 %) | 402 | 320 | 1000 | 1200 | 1257 | 9.51 | ✅ |
| PR14 GET /reportes/alerts | 444 | 0 (0.00 %) | 384 | 310 | 960 | 1100 | 1193 | 7.35 | ✅ |
| PR15 GET /reportes/reports/inventory | 394 | 0 (0.00 %) | 321 | 260 | 860 | 1000 | 1148 | 6.52 | ✅ |

## Estrés — 200 usuarios, ramp-up 30 u/s, 60 s

Reporte interactivo: [`resultados_juan_k8s/despues/estres.html`](resultados_juan_k8s/despues/estres.html)

| Prueba | Peticiones | Errores | Media | P50 | P95 | P99 | Máx | req/s | RNF06 |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| PR01 GET /inventario/inventory/stock | 343 | 0 (0.00 %) | 1247 | 640 | 5300 | 11000 | 12675 | 4.80 | ⚠️ |
| PR02 GET /inventario/inventory/stock?id_bodega | 230 | 0 (0.00 %) | 1412 | 730 | 5200 | 12000 | 12180 | 3.22 | ⚠️ |
| PR03 GET /inventario/inventory/stock?id_producto | 221 | 0 (0.00 %) | 1190 | 720 | 4800 | 12000 | 12194 | 3.09 | ⚠️ |
| PR04 GET /inventario/inventory/movements | 213 | 0 (0.00 %) | 1344 | 830 | 4900 | 10000 | 12016 | 2.98 | ⚠️ |
| PR05 GET /inventario/warehouses | 133 | 0 (0.00 %) | 1098 | 640 | 3700 | 6700 | 12785 | 1.86 | ⚠️ |
| PR06 POST /inventario/inventory/movements (ENTRADA) | 107 | 0 (0.00 %) | 5329 | 2700 | 14000 | 15000 | 15712 | 1.50 | ⚠️ |
| PR07 POST /inventario/inventory/transfers | 45 | 0 (0.00 %) | 5753 | 3600 | 15000 | 15000 | 15498 | 0.63 | ⚠️ |
| PR08 GET /abastecimiento/suppliers | 167 | 0 (0.00 %) | 1423 | 840 | 5400 | 13000 | 13258 | 2.34 | ⚠️ |
| PR09 GET /abastecimiento/purchase-orders | 134 | 0 (0.00 %) | 1646 | 980 | 12000 | 13000 | 13149 | 1.87 | ⚠️ |
| PR10 POST /abastecimiento/purchase-orders | 53 | 0 (0.00 %) | 3302 | 1700 | 13000 | 16000 | 15514 | 0.74 | ⚠️ |
| PR11 GET /ventas/sales | 185 | 0 (0.00 %) | 1105 | 690 | 4000 | 5400 | 12677 | 2.59 | ⚠️ |
| PR12 POST /ventas/sales (Ventas -> Inventario) | 106 | 0 (0.00 %) | 7055 | 4800 | 16000 | 17000 | 17364 | 1.48 | ⚠️ |
| PR13 GET /reportes/reports/dashboard | 240 | 0 (0.00 %) | 1422 | 870 | 4600 | 12000 | 12436 | 3.36 | ⚠️ |
| PR14 GET /reportes/alerts | 197 | 0 (0.00 %) | 1245 | 810 | 5000 | 5700 | 11481 | 2.76 | ⚠️ |
| PR15 GET /reportes/reports/inventory | 230 | 0 (0.00 %) | 1273 | 630 | 4600 | 12000 | 12773 | 3.22 | ⚠️ |
