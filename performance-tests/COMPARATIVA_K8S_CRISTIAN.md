# Comparativa antes / después de optimizaciones — Cristian Bermúdez

_Generado con `comparar_cristian.py` el 2026-12-08 10:49._

- **Antes:** `resultados_cristian_k8s/antes`
- **Después:** `resultados_cristian_k8s/despues`

Métricas agregadas por Locust (incluyen las filas `SETUP` de login inicial). Tiempos en ms.

## Resumen por escenario

| Escenario | Métrica | Antes | Después | Cambio |
| :--- | :--- | ---: | ---: | :--- |
| Carga normal (30 usuarios, 60 s) | Peticiones | 1699 | 1878 | +11 % (mejora) |
|  | Throughput (req/s) | 28.2 | 31.2 | +11 % (mejora) |
|  | Tiempo medio | 154 | 45 | -71 % (mejora) |
|  | P50 | 24 | 19 | -21 % (mejora) |
|  | P95 | 920 | 120 | -87 % (mejora) |
|  | P99 | 2300 | 820 | -64 % (mejora) |
|  | Errores PC01-PC15 (%) | 0.00 | 0.00 | — |
| Carga pico (100 usuarios, 60 s) | Peticiones | 1446 | 2826 | +95 % (mejora) |
|  | Throughput (req/s) | 24.0 | 46.9 | +95 % (mejora) |
|  | Tiempo medio | 3113 | 1218 | -61 % (mejora) |
|  | P50 | 2100 | 34 | -98 % (mejora) |
|  | P95 | 8900 | 6600 | -26 % (mejora) |
|  | P99 | 16000 | 9600 | -40 % (mejora) |
|  | Errores PC01-PC15 (%) | 14.66 | 0.00 | -100 % (mejora) |
| Estrés por escalones (50→300 usuarios, 120 s) | Peticiones | 7424 | 13898 | +87 % (mejora) |
|  | Throughput (req/s) | 61.5 | 115.2 | +87 % (mejora) |
|  | Tiempo medio | 1606 | 506 | -68 % (mejora) |
|  | P50 | 6 | 39 | +550 % (empeora) |
|  | P95 | 8600 | 2900 | -66 % (mejora) |
|  | P99 | 22000 | 6000 | -73 % (mejora) |
|  | Errores PC01-PC15 (%) | 74.75 | 0.00 | -100 % (mejora) |
| Spike (20→250→20 usuarios, 75 s) | Peticiones | 937 | 3489 | +272 % (mejora) |
|  | Throughput (req/s) | 12.5 | 46.3 | +272 % (mejora) |
|  | Tiempo medio | 2528 | 1260 | -50 % (mejora) |
|  | P50 | 8 | 36 | +350 % (empeora) |
|  | P95 | 21000 | 8300 | -60 % (mejora) |
|  | P99 | 32000 | 14000 | -56 % (mejora) |
|  | Errores PC01-PC15 (%) | 76.99 | 0.00 | -100 % (mejora) |

## Carga normal (30 usuarios, 60 s): P95 por prueba

| Prueba | P95 antes | P95 después | Cambio | Errores antes | Errores después |
| :--- | ---: | ---: | :--- | ---: | ---: |
| PC01 POST /usuarios/auth/login | 2000 | 350 | -82 % (mejora) | 0 | 0 |
| PC02 POST /usuarios/auth/login (inválido -> 401) | 1400 | 280 | -80 % (mejora) | 0 | 0 |
| PC03 POST /usuarios/auth/register | 1400 | 1000 | -29 % (mejora) | 0 | 0 |
| PC04 POST /usuarios/auth/verify | 850 | 23 | -97 % (mejora) | 0 | 0 |
| PC05 GET /usuarios/users | 1100 | 39 | -96 % (mejora) | 0 | 0 |
| PC06 GET /usuarios/auth/me | 960 | 26 | -97 % (mejora) | 0 | 0 |
| PC07 GET /usuarios/roles | 1100 | 61 | -94 % (mejora) | 0 | 0 |
| PC08 GET /usuarios/users sin JWT (-> 401) | 12 | 12 | +0 % (igual) | 0 | 0 |
| PC09 GET /catalogo/products | 36 | 29 | -19 % (mejora) | 0 | 0 |
| PC10 GET /catalogo/products?q= | 35 | 27 | -23 % (mejora) | 0 | 0 |
| PC11 GET /catalogo/products?id_categoria= | 31 | 25 | -19 % (mejora) | 0 | 0 |
| PC12 GET /catalogo/products?q=&id_categoria=&activo= | 33 | 25 | -24 % (mejora) | 0 | 0 |
| PC13 GET /catalogo/categories | 27 | 22 | -19 % (mejora) | 0 | 0 |
| PC14 GET /catalogo/products/{id} | 29 | 24 | -17 % (mejora) | 0 | 0 |
| PC15 Flujo POS categorías->filtro->detalle | 29 | 22 | -24 % (mejora) | 0 | 0 |

## Carga pico (100 usuarios, 60 s): P95 por prueba

| Prueba | P95 antes | P95 después | Cambio | Errores antes | Errores después |
| :--- | ---: | ---: | :--- | ---: | ---: |
| PC01 POST /usuarios/auth/login | 8500 | 10000 | +18 % (empeora) | 25 | 0 |
| PC02 POST /usuarios/auth/login (inválido -> 401) | 8900 | 8500 | -4 % (mejora) | 16 | 0 |
| PC03 POST /usuarios/auth/register | 7000 | 9600 | +37 % (empeora) | 15 | 0 |
| PC04 POST /usuarios/auth/verify | 8100 | 6000 | -26 % (mejora) | 39 | 0 |
| PC05 GET /usuarios/users | 8800 | 6200 | -30 % (mejora) | 39 | 0 |
| PC06 GET /usuarios/auth/me | 8500 | 5900 | -31 % (mejora) | 21 | 0 |
| PC07 GET /usuarios/roles | 7700 | 5200 | -32 % (mejora) | 13 | 0 |
| PC08 GET /usuarios/users sin JWT (-> 401) | 3900 | 720 | -82 % (mejora) | 0 | 0 |
| PC09 GET /catalogo/products | 4000 | 410 | -90 % (mejora) | 0 | 0 |
| PC10 GET /catalogo/products?q= | 3900 | 470 | -88 % (mejora) | 0 | 0 |
| PC11 GET /catalogo/products?id_categoria= | 3900 | 480 | -88 % (mejora) | 0 | 0 |
| PC12 GET /catalogo/products?q=&id_categoria=&activo= | 3800 | 600 | -84 % (mejora) | 0 | 0 |
| PC13 GET /catalogo/categories | 4500 | 180 | -96 % (mejora) | 0 | 0 |
| PC14 GET /catalogo/products/{id} | 3900 | 480 | -88 % (mejora) | 0 | 0 |
| PC15 Flujo POS categorías->filtro->detalle | 3900 | 790 | -80 % (mejora) | 0 | 0 |

## Estrés por escalones (50→300 usuarios, 120 s): P95 por prueba

| Prueba | P95 antes | P95 después | Cambio | Errores antes | Errores después |
| :--- | ---: | ---: | :--- | ---: | ---: |
| PC01 POST /usuarios/auth/login | 9300 | 5900 | -37 % (mejora) | 277 | 0 |
| PC02 POST /usuarios/auth/login (inválido -> 401) | 9500 | 5800 | -39 % (mejora) | 205 | 0 |
| PC03 POST /usuarios/auth/register | 9400 | 6100 | -35 % (mejora) | 96 | 0 |
| PC04 POST /usuarios/auth/verify | 8800 | 3300 | -62 % (mejora) | 397 | 0 |
| PC05 GET /usuarios/users | 8400 | 3900 | -54 % (mejora) | 420 | 0 |
| PC06 GET /usuarios/auth/me | 8400 | 3300 | -61 % (mejora) | 301 | 0 |
| PC07 GET /usuarios/roles | 7900 | 3100 | -61 % (mejora) | 203 | 0 |
| PC08 GET /usuarios/users sin JWT (-> 401) | 7700 | 1100 | -86 % (mejora) | 165 | 0 |
| PC09 GET /catalogo/products | 5300 | 1200 | -77 % (mejora) | 617 | 0 |
| PC10 GET /catalogo/products?q= | 5100 | 1100 | -78 % (mejora) | 493 | 0 |
| PC11 GET /catalogo/products?id_categoria= | 5300 | 1400 | -74 % (mejora) | 416 | 0 |
| PC12 GET /catalogo/products?q=&id_categoria=&activo= | 5500 | 1200 | -78 % (mejora) | 272 | 0 |
| PC13 GET /catalogo/categories | 5300 | 1100 | -79 % (mejora) | 415 | 0 |
| PC14 GET /catalogo/products/{id} | 5200 | 980 | -81 % (mejora) | 409 | 0 |
| PC15 Flujo POS categorías->filtro->detalle | 5100 | 1100 | -78 % (mejora) | 220 | 0 |

## Spike (20→250→20 usuarios, 75 s): P95 por prueba

| Prueba | P95 antes | P95 después | Cambio | Errores antes | Errores después |
| :--- | ---: | ---: | :--- | ---: | ---: |
| PC01 POST /usuarios/auth/login | 360 | 12000 | +3233 % (empeora) | 27 | 0 |
| PC02 POST /usuarios/auth/login (inválido -> 401) | 12000 | 11000 | -8 % (mejora) | 18 | 0 |
| PC03 POST /usuarios/auth/register | 420 | 11000 | +2519 % (empeora) | 10 | 0 |
| PC04 POST /usuarios/auth/verify | 68 | 7200 | +10488 % (empeora) | 48 | 0 |
| PC05 GET /usuarios/users | 42 | 7100 | +16805 % (empeora) | 47 | 0 |
| PC06 GET /usuarios/auth/me | 25 | 8700 | +34700 % (empeora) | 40 | 0 |
| PC07 GET /usuarios/roles | 25 | 9800 | +39100 % (empeora) | 23 | 0 |
| PC08 GET /usuarios/users sin JWT (-> 401) | 13 | 280 | +2054 % (empeora) | 14 | 0 |
| PC09 GET /catalogo/products | 32 | 520 | +1525 % (empeora) | 65 | 0 |
| PC10 GET /catalogo/products?q= | 35 | 470 | +1243 % (empeora) | 68 | 0 |
| PC11 GET /catalogo/products?id_categoria= | 26 | 670 | +2477 % (empeora) | 42 | 0 |
| PC12 GET /catalogo/products?q=&id_categoria=&activo= | 31 | 1200 | +3771 % (empeora) | 29 | 0 |
| PC13 GET /catalogo/categories | 32 | 590 | +1744 % (empeora) | 44 | 0 |
| PC14 GET /catalogo/products/{id} | 26 | 390 | +1400 % (empeora) | 45 | 0 |
| PC15 Flujo POS categorías->filtro->detalle | 27 | 490 | +1715 % (empeora) | 32 | 0 |
