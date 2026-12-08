# Resultados de las 15 pruebas de rendimiento — Cristian Bermúdez

_Generado con `resumen_cristian.py` el 2026-12-08 10:49. Todas las peticiones pasaron por el API Gateway (`http://localhost:8000/api`)._

Criterio: ✅ si P95 < 2000 ms y error < 1 % (RNF06). Tiempos en ms.

## Resumen por escenario

| Escenario | Peticiones | Errores | Media | P50 | P95 | P99 | Máx | req/s |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Carga normal — 30 usuarios, 60 s | 1699 | 0 (0.00 %) | 154 | 24 | 920 | 2300 | 2783 | 28.23 |
| Carga pico — 100 usuarios, 60 s | 1446 | 168 (11.62 %) | 3113 | 2100 | 8900 | 16000 | 17488 | 24.01 |
| Estrés por escalones — 50→100→200→300 usuarios, 120 s | 7424 | 5398 (72.71 %) | 1606 | 6 | 8600 | 22000 | 27788 | 61.47 |
| Spike — 20→250→20 usuarios, 75 s | 937 | 649 (69.26 %) | 2528 | 8 | 21000 | 32000 | 43166 | 12.45 |

## Carga normal — 30 usuarios, 60 s

Reporte interactivo: [`resultados_cristian_k8s/antes/normal.html`](resultados_cristian_k8s/antes/normal.html)

| Prueba | Peticiones | Errores | Media | P50 | P95 | P99 | Máx | req/s | RNF06 |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| PC01 POST /usuarios/auth/login | 91 | 0 (0.00 %) | 656 | 420 | 2000 | 2800 | 2783 | 1.51 | ⚠️ |
| PC02 POST /usuarios/auth/login (inválido -> 401) | 61 | 0 (0.00 %) | 609 | 460 | 1400 | 2700 | 2707 | 1.01 | ✅ |
| PC03 POST /usuarios/auth/register | 29 | 0 (0.00 %) | 626 | 490 | 1400 | 2700 | 2681 | 0.48 | ✅ |
| PC04 POST /usuarios/auth/verify | 101 | 0 (0.00 %) | 134 | 18 | 850 | 1800 | 2105 | 1.68 | ✅ |
| PC05 GET /usuarios/users | 151 | 0 (0.00 %) | 205 | 28 | 1100 | 1800 | 2167 | 2.51 | ✅ |
| PC06 GET /usuarios/auth/me | 111 | 0 (0.00 %) | 158 | 24 | 960 | 1400 | 2088 | 1.84 | ✅ |
| PC07 GET /usuarios/roles | 59 | 0 (0.00 %) | 183 | 22 | 1100 | 2200 | 2245 | 0.98 | ✅ |
| PC08 GET /usuarios/users sin JWT (-> 401) | 52 | 0 (0.00 %) | 10 | 9 | 12 | 13 | 13 | 0.86 | ✅ |
| PC09 GET /catalogo/products | 174 | 0 (0.00 %) | 29 | 28 | 36 | 39 | 65 | 2.89 | ✅ |
| PC10 GET /catalogo/products?q= | 145 | 0 (0.00 %) | 25 | 24 | 35 | 40 | 44 | 2.41 | ✅ |
| PC11 GET /catalogo/products?id_categoria= | 119 | 0 (0.00 %) | 23 | 23 | 31 | 33 | 33 | 1.98 | ✅ |
| PC12 GET /catalogo/products?q=&id_categoria=&activo= | 94 | 0 (0.00 %) | 23 | 22 | 33 | 57 | 57 | 1.56 | ✅ |
| PC13 GET /catalogo/categories | 110 | 0 (0.00 %) | 21 | 20 | 27 | 33 | 51 | 1.83 | ✅ |
| PC14 GET /catalogo/products/{id} | 126 | 0 (0.00 %) | 23 | 22 | 29 | 30 | 30 | 2.09 | ✅ |
| PC15 Flujo POS categorías->filtro->detalle | 186 | 0 (0.00 %) | 22 | 21 | 29 | 35 | 65 | 3.09 | ✅ |

## Carga pico — 100 usuarios, 60 s

Reporte interactivo: [`resultados_cristian_k8s/antes/pico.html`](resultados_cristian_k8s/antes/pico.html)

| Prueba | Peticiones | Errores | Media | P50 | P95 | P99 | Máx | req/s | RNF06 |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| PC01 POST /usuarios/auth/login | 62 | 25 (40.32 %) | 4786 | 4100 | 8500 | 17000 | 16739 | 1.03 | ⚠️ |
| PC02 POST /usuarios/auth/login (inválido -> 401) | 41 | 16 (39.02 %) | 5088 | 4200 | 8900 | 15000 | 14602 | 0.68 | ⚠️ |
| PC03 POST /usuarios/auth/register | 23 | 15 (65.22 %) | 4243 | 4000 | 7000 | 8800 | 8831 | 0.38 | ⚠️ |
| PC04 POST /usuarios/auth/verify | 83 | 39 (46.99 %) | 4498 | 4000 | 8100 | 8900 | 8885 | 1.38 | ⚠️ |
| PC05 GET /usuarios/users | 86 | 39 (45.35 %) | 4509 | 3600 | 8800 | 13000 | 12786 | 1.43 | ⚠️ |
| PC06 GET /usuarios/auth/me | 61 | 21 (34.43 %) | 4105 | 3300 | 8500 | 8900 | 8938 | 1.01 | ⚠️ |
| PC07 GET /usuarios/roles | 36 | 13 (36.11 %) | 4380 | 3600 | 7700 | 13000 | 12566 | 0.60 | ⚠️ |
| PC08 GET /usuarios/users sin JWT (-> 401) | 53 | 0 (0.00 %) | 1482 | 1000 | 3900 | 4000 | 4020 | 0.88 | ⚠️ |
| PC09 GET /catalogo/products | 99 | 0 (0.00 %) | 1673 | 1300 | 4000 | 6300 | 6280 | 1.64 | ⚠️ |
| PC10 GET /catalogo/products?q= | 113 | 0 (0.00 %) | 1618 | 1000 | 3900 | 6300 | 9011 | 1.88 | ⚠️ |
| PC11 GET /catalogo/products?id_categoria= | 93 | 0 (0.00 %) | 1635 | 1100 | 3900 | 10000 | 10272 | 1.54 | ⚠️ |
| PC12 GET /catalogo/products?q=&id_categoria=&activo= | 77 | 0 (0.00 %) | 1385 | 860 | 3800 | 3900 | 3897 | 1.28 | ⚠️ |
| PC13 GET /catalogo/categories | 79 | 0 (0.00 %) | 1867 | 1500 | 4500 | 8500 | 8522 | 1.31 | ⚠️ |
| PC14 GET /catalogo/products/{id} | 88 | 0 (0.00 %) | 1512 | 1100 | 3900 | 3900 | 3928 | 1.46 | ⚠️ |
| PC15 Flujo POS categorías->filtro->detalle | 152 | 0 (0.00 %) | 1324 | 870 | 3900 | 4600 | 4609 | 2.52 | ⚠️ |

**Errores registrados:**

| Prueba | Error | Ocurrencias |
| :--- | :--- | ---: |
| PC07 GET /usuarios/roles | CatchResponseError('esperado 200, recibido 503') | 13 |
| PC05 GET /usuarios/users | CatchResponseError('esperado 200, recibido 503') | 39 |
| PC01 POST /usuarios/auth/login | CatchResponseError('esperado 200, recibido 503') | 25 |
| PC06 GET /usuarios/auth/me | CatchResponseError('esperado 200, recibido 503') | 21 |
| PC02 POST /usuarios/auth/login (inválido -> 401) | CatchResponseError('esperado 401, recibido 503') | 16 |
| PC04 POST /usuarios/auth/verify | CatchResponseError('esperado 200, recibido 503') | 39 |
| PC03 POST /usuarios/auth/register | CatchResponseError('esperado 201, recibido 503') | 15 |

## Estrés por escalones — 50→100→200→300 usuarios, 120 s

Reporte interactivo: [`resultados_cristian_k8s/antes/estres.html`](resultados_cristian_k8s/antes/estres.html)

| Prueba | Peticiones | Errores | Media | P50 | P95 | P99 | Máx | req/s | RNF06 |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| PC01 POST /usuarios/auth/login | 385 | 277 (71.95 %) | 1932 | 4 | 9300 | 12000 | 13961 | 3.19 | ⚠️ |
| PC02 POST /usuarios/auth/login (inválido -> 401) | 277 | 205 (74.01 %) | 2021 | 5 | 9500 | 22000 | 22113 | 2.29 | ⚠️ |
| PC03 POST /usuarios/auth/register | 132 | 96 (72.73 %) | 2164 | 5 | 9400 | 12000 | 21961 | 1.09 | ⚠️ |
| PC04 POST /usuarios/auth/verify | 520 | 397 (76.35 %) | 1931 | 5 | 8800 | 21000 | 27640 | 4.31 | ⚠️ |
| PC05 GET /usuarios/users | 519 | 420 (80.92 %) | 1686 | 5 | 8400 | 16000 | 25573 | 4.30 | ⚠️ |
| PC06 GET /usuarios/auth/me | 382 | 301 (78.80 %) | 1592 | 4 | 8400 | 14000 | 21807 | 3.16 | ⚠️ |
| PC07 GET /usuarios/roles | 256 | 203 (79.30 %) | 1513 | 4 | 7900 | 17000 | 27679 | 2.12 | ⚠️ |
| PC08 GET /usuarios/users sin JWT (-> 401) | 270 | 165 (61.11 %) | 1704 | 5 | 7700 | 22000 | 25106 | 2.24 | ⚠️ |
| PC09 GET /catalogo/products | 799 | 617 (77.22 %) | 1061 | 5 | 5300 | 17000 | 25883 | 6.62 | ⚠️ |
| PC10 GET /catalogo/products?q= | 646 | 493 (76.32 %) | 1147 | 5 | 5100 | 22000 | 25545 | 5.35 | ⚠️ |
| PC11 GET /catalogo/products?id_categoria= | 536 | 416 (77.61 %) | 1012 | 5 | 5300 | 17000 | 25905 | 4.44 | ⚠️ |
| PC12 GET /catalogo/products?q=&id_categoria=&activo= | 368 | 272 (73.91 %) | 1125 | 5 | 5500 | 21000 | 21821 | 3.05 | ⚠️ |
| PC13 GET /catalogo/categories | 539 | 415 (76.99 %) | 1020 | 5 | 5300 | 16000 | 25929 | 4.46 | ⚠️ |
| PC14 GET /catalogo/products/{id} | 522 | 409 (78.35 %) | 1150 | 5 | 5200 | 25000 | 25839 | 4.32 | ⚠️ |
| PC15 Flujo POS categorías->filtro->detalle | 412 | 220 (53.40 %) | 1340 | 20 | 5100 | 20000 | 25313 | 3.41 | ⚠️ |

**Errores registrados:**

| Prueba | Error | Ocurrencias |
| :--- | :--- | ---: |
| PC14 GET /catalogo/products/{id} | CatchResponseError('esperado 200, recibido 503') | 366 |
| PC15 Flujo POS categorías->filtro->detalle | CatchResponseError('esperado 200, recibido 401') | 24 |
| PC07 GET /usuarios/roles | CatchResponseError('esperado 200, recibido 503') | 184 |
| SETUP carga ids catálogo | HTTPError('401 Client Error: Unauthorized for url: SETUP carga ids catálogo') | 1 |
| PC06 GET /usuarios/auth/me | CatchResponseError('esperado 200, recibido 401') | 26 |
| PC05 GET /usuarios/users | CatchResponseError('esperado 200, recibido 401') | 45 |
| PC12 GET /catalogo/products?q=&id_categoria=&activo= | CatchResponseError('esperado 200, recibido 503') | 246 |
| PC04 POST /usuarios/auth/verify | CatchResponseError('esperado 200, recibido 401') | 27 |
| PC05 GET /usuarios/users | CatchResponseError('esperado 200, recibido 503') | 375 |
| PC01 POST /usuarios/auth/login | CatchResponseError('esperado 200, recibido 503') | 277 |
| PC13 GET /catalogo/categories | CatchResponseError('esperado 200, recibido 401') | 42 |
| PC11 GET /catalogo/products?id_categoria= | CatchResponseError('esperado 200, recibido 503') | 385 |
| PC06 GET /usuarios/auth/me | CatchResponseError('esperado 200, recibido 503') | 275 |
| PC07 GET /usuarios/roles | CatchResponseError('esperado 200, recibido 401') | 19 |
| SETUP carga ids catálogo | HTTPError('503 Server Error: Service Temporarily Unavailable for url: SETUP carga ids catálogo') | 373 |
| SETUP login inicial | CatchResponseError('login inicial falló: 503') | 118 |
| PC02 POST /usuarios/auth/login (inválido -> 401) | CatchResponseError('esperado 401, recibido 503') | 205 |
| PC11 GET /catalogo/products?id_categoria= | CatchResponseError('esperado 200, recibido 401') | 31 |
| PC13 GET /catalogo/categories | CatchResponseError('esperado 200, recibido 503') | 373 |
| PC10 GET /catalogo/products?q= | CatchResponseError('esperado 200, recibido 401') | 51 |
| PC04 POST /usuarios/auth/verify | CatchResponseError('esperado 200, recibido 503') | 370 |
| PC09 GET /catalogo/products | CatchResponseError('esperado 200, recibido 401') | 61 |
| PC15 Flujo POS categorías->filtro->detalle | CatchResponseError('esperado 200, recibido 503') | 196 |
| PC08 GET /usuarios/users sin JWT (-> 401) | CatchResponseError('esperado 401, recibido 503') | 165 |
| PC03 POST /usuarios/auth/register | CatchResponseError('esperado 201, recibido 503') | 96 |
| PC09 GET /catalogo/products | CatchResponseError('esperado 200, recibido 503') | 556 |
| PC14 GET /catalogo/products/{id} | CatchResponseError('esperado 200, recibido 401') | 43 |
| PC10 GET /catalogo/products?q= | CatchResponseError('esperado 200, recibido 503') | 442 |
| PC12 GET /catalogo/products?q=&id_categoria=&activo= | CatchResponseError('esperado 200, recibido 401') | 26 |

## Spike — 20→250→20 usuarios, 75 s

Reporte interactivo: [`resultados_cristian_k8s/antes/spike.html`](resultados_cristian_k8s/antes/spike.html)

| Prueba | Peticiones | Errores | Media | P50 | P95 | P99 | Máx | req/s | RNF06 |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| PC01 POST /usuarios/auth/login | 53 | 27 (50.94 %) | 231 | 6 | 360 | 6200 | 6226 | 0.70 | ⚠️ |
| PC02 POST /usuarios/auth/login (inválido -> 401) | 29 | 18 (62.07 %) | 1278 | 5 | 12000 | 23000 | 22898 | 0.39 | ⚠️ |
| PC03 POST /usuarios/auth/register | 14 | 10 (71.43 %) | 79 | 4 | 420 | 420 | 424 | 0.19 | ⚠️ |
| PC04 POST /usuarios/auth/verify | 60 | 48 (80.00 %) | 733 | 7 | 68 | 23000 | 22545 | 0.80 | ⚠️ |
| PC05 GET /usuarios/users | 57 | 47 (82.46 %) | 302 | 4 | 42 | 17000 | 16595 | 0.76 | ⚠️ |
| PC06 GET /usuarios/auth/me | 47 | 40 (85.11 %) | 8 | 4 | 25 | 27 | 27 | 0.62 | ⚠️ |
| PC07 GET /usuarios/roles | 29 | 23 (79.31 %) | 10 | 7 | 25 | 27 | 27 | 0.39 | ⚠️ |
| PC08 GET /usuarios/users sin JWT (-> 401) | 26 | 14 (53.85 %) | 638 | 6 | 13 | 16000 | 16434 | 0.35 | ⚠️ |
| PC09 GET /catalogo/products | 81 | 65 (80.25 %) | 15 | 4 | 32 | 380 | 383 | 1.08 | ⚠️ |
| PC10 GET /catalogo/products?q= | 84 | 68 (80.95 %) | 871 | 5 | 35 | 23000 | 23039 | 1.12 | ⚠️ |
| PC11 GET /catalogo/products?id_categoria= | 51 | 42 (82.35 %) | 10 | 8 | 26 | 53 | 53 | 0.68 | ⚠️ |
| PC12 GET /catalogo/products?q=&id_categoria=&activo= | 38 | 29 (76.32 %) | 444 | 8 | 31 | 17000 | 16504 | 0.51 | ⚠️ |
| PC13 GET /catalogo/categories | 55 | 44 (80.00 %) | 736 | 6 | 32 | 23000 | 23262 | 0.73 | ⚠️ |
| PC14 GET /catalogo/products/{id} | 51 | 45 (88.24 %) | 662 | 5 | 26 | 17000 | 16749 | 0.68 | ⚠️ |
| PC15 Flujo POS categorías->filtro->detalle | 42 | 32 (76.19 %) | 753 | 9 | 27 | 17000 | 16712 | 0.56 | ⚠️ |

**Errores registrados:**

| Prueba | Error | Ocurrencias |
| :--- | :--- | ---: |
| PC14 GET /catalogo/products/{id} | CatchResponseError('esperado 200, recibido 502') | 3 |
| PC06 GET /usuarios/auth/me | CatchResponseError('esperado 200, recibido 502') | 3 |
| PC07 GET /usuarios/roles | CatchResponseError('esperado 200, recibido 502') | 2 |
| PC01 POST /usuarios/auth/login | CatchResponseError('esperado 200, recibido 502') | 5 |
| PC14 GET /catalogo/products/{id} | CatchResponseError('esperado 200, recibido 503') | 26 |
| PC15 Flujo POS categorías->filtro->detalle | CatchResponseError('esperado 200, recibido 401') | 15 |
| PC07 GET /usuarios/roles | CatchResponseError('esperado 200, recibido 503') | 13 |
| PC09 GET /catalogo/products | CatchResponseError('esperado 200, recibido 502') | 8 |
| PC06 GET /usuarios/auth/me | CatchResponseError('esperado 200, recibido 401') | 13 |
| PC10 GET /catalogo/products?q= | CatchResponseError('esperado 200, recibido 502') | 7 |
| PC05 GET /usuarios/users | CatchResponseError('esperado 200, recibido 401') | 15 |
| PC12 GET /catalogo/products?q=&id_categoria=&activo= | CatchResponseError('esperado 200, recibido 503') | 13 |
| PC04 POST /usuarios/auth/verify | CatchResponseError('esperado 200, recibido 401') | 17 |
| PC05 GET /usuarios/users | CatchResponseError('esperado 200, recibido 503') | 28 |
| PC01 POST /usuarios/auth/login | CatchResponseError('esperado 200, recibido 503') | 22 |
| PC13 GET /catalogo/categories | CatchResponseError('esperado 200, recibido 401') | 15 |
| PC15 Flujo POS categorías->filtro->detalle | CatchResponseError('esperado 200, recibido 502') | 3 |
| PC11 GET /catalogo/products?id_categoria= | CatchResponseError('esperado 200, recibido 503') | 20 |
| PC06 GET /usuarios/auth/me | CatchResponseError('esperado 200, recibido 503') | 24 |
| PC07 GET /usuarios/roles | CatchResponseError('esperado 200, recibido 401') | 8 |
| SETUP carga ids catálogo | HTTPError('503 Server Error: Service Temporarily Unavailable for url: SETUP carga ids catálogo') | 69 |
| SETUP login inicial | CatchResponseError('login inicial falló: 503') | 26 |
| PC02 POST /usuarios/auth/login (inválido -> 401) | CatchResponseError('esperado 401, recibido 503') | 16 |
| PC11 GET /catalogo/products?id_categoria= | CatchResponseError('esperado 200, recibido 401') | 17 |
| PC13 GET /catalogo/categories | CatchResponseError('esperado 200, recibido 503') | 29 |
| SETUP carga ids catálogo | HTTPError('502 Server Error: Bad Gateway for url: SETUP carga ids catálogo') | 2 |
| PC10 GET /catalogo/products?q= | CatchResponseError('esperado 200, recibido 401') | 23 |
| PC04 POST /usuarios/auth/verify | CatchResponseError('esperado 200, recibido 503') | 23 |
| PC09 GET /catalogo/products | CatchResponseError('esperado 200, recibido 401') | 15 |
| PC15 Flujo POS categorías->filtro->detalle | CatchResponseError('esperado 200, recibido 503') | 14 |
| PC08 GET /usuarios/users sin JWT (-> 401) | CatchResponseError('esperado 401, recibido 503') | 14 |
| PC02 POST /usuarios/auth/login (inválido -> 401) | CatchResponseError('esperado 401, recibido 502') | 2 |
| PC03 POST /usuarios/auth/register | CatchResponseError('esperado 201, recibido 503') | 10 |
| PC11 GET /catalogo/products?id_categoria= | CatchResponseError('esperado 200, recibido 502') | 5 |
| PC09 GET /catalogo/products | CatchResponseError('esperado 200, recibido 503') | 42 |
| PC04 POST /usuarios/auth/verify | CatchResponseError('esperado 200, recibido 502') | 8 |
| PC14 GET /catalogo/products/{id} | CatchResponseError('esperado 200, recibido 401') | 16 |
| PC10 GET /catalogo/products?q= | CatchResponseError('esperado 200, recibido 503') | 38 |
| PC05 GET /usuarios/users | CatchResponseError('esperado 200, recibido 502') | 4 |
| PC12 GET /catalogo/products?q=&id_categoria=&activo= | CatchResponseError('esperado 200, recibido 401') | 10 |
| PC12 GET /catalogo/products?q=&id_categoria=&activo= | CatchResponseError('esperado 200, recibido 502') | 6 |
