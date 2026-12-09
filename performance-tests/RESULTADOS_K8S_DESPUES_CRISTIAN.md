# Resultados de las 15 pruebas de rendimiento — Cristian Bermúdez

_Generado con `resumen_cristian.py` el 2026-12-08 10:49. Todas las peticiones pasaron por el API Gateway (`http://localhost:8000/api`)._

Criterio: ✅ si P95 < 2000 ms y error < 1 % (RNF06). Tiempos en ms.

## Resumen por escenario

| Escenario | Peticiones | Errores | Media | P50 | P95 | P99 | Máx | req/s |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Carga normal — 30 usuarios, 60 s | 1878 | 0 (0.00 %) | 45 | 19 | 120 | 820 | 1428 | 31.23 |
| Carga pico — 100 usuarios, 60 s | 2826 | 0 (0.00 %) | 1218 | 34 | 6600 | 9600 | 14094 | 46.91 |
| Estrés por escalones — 50→100→200→300 usuarios, 120 s | 13898 | 0 (0.00 %) | 506 | 39 | 2900 | 6000 | 13139 | 115.20 |
| Spike — 20→250→20 usuarios, 75 s | 3489 | 0 (0.00 %) | 1260 | 36 | 8300 | 14000 | 19190 | 46.31 |

## Carga normal — 30 usuarios, 60 s

Reporte interactivo: [`resultados_cristian_k8s/despues/normal.html`](resultados_cristian_k8s/despues/normal.html)

| Prueba | Peticiones | Errores | Media | P50 | P95 | P99 | Máx | req/s | RNF06 |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| PC01 POST /usuarios/auth/login | 100 | 0 (0.00 %) | 154 | 110 | 350 | 1400 | 1428 | 1.66 | ✅ |
| PC02 POST /usuarios/auth/login (inválido -> 401) | 53 | 0 (0.00 %) | 156 | 110 | 280 | 1300 | 1251 | 0.88 | ✅ |
| PC03 POST /usuarios/auth/register | 34 | 0 (0.00 %) | 200 | 120 | 1000 | 1100 | 1089 | 0.57 | ✅ |
| PC04 POST /usuarios/auth/verify | 133 | 0 (0.00 %) | 16 | 15 | 23 | 77 | 103 | 2.21 | ✅ |
| PC05 GET /usuarios/users | 139 | 0 (0.00 %) | 26 | 25 | 39 | 120 | 160 | 2.31 | ✅ |
| PC06 GET /usuarios/auth/me | 96 | 0 (0.00 %) | 20 | 19 | 26 | 130 | 132 | 1.60 | ✅ |
| PC07 GET /usuarios/roles | 73 | 0 (0.00 %) | 20 | 17 | 61 | 92 | 92 | 1.21 | ✅ |
| PC08 GET /usuarios/users sin JWT (-> 401) | 73 | 0 (0.00 %) | 8 | 8 | 12 | 13 | 13 | 1.21 | ✅ |
| PC09 GET /catalogo/products | 220 | 0 (0.00 %) | 21 | 21 | 29 | 32 | 34 | 3.66 | ✅ |
| PC10 GET /catalogo/products?q= | 178 | 0 (0.00 %) | 19 | 19 | 27 | 31 | 47 | 2.96 | ✅ |
| PC11 GET /catalogo/products?id_categoria= | 132 | 0 (0.00 %) | 18 | 18 | 25 | 28 | 28 | 2.20 | ✅ |
| PC12 GET /catalogo/products?q=&id_categoria=&activo= | 105 | 0 (0.00 %) | 17 | 17 | 25 | 27 | 32 | 1.75 | ✅ |
| PC13 GET /catalogo/categories | 130 | 0 (0.00 %) | 16 | 17 | 22 | 25 | 28 | 2.16 | ✅ |
| PC14 GET /catalogo/products/{id} | 124 | 0 (0.00 %) | 18 | 18 | 24 | 34 | 34 | 2.06 | ✅ |
| PC15 Flujo POS categorías->filtro->detalle | 198 | 0 (0.00 %) | 16 | 17 | 22 | 27 | 30 | 3.29 | ✅ |

## Carga pico — 100 usuarios, 60 s

Reporte interactivo: [`resultados_cristian_k8s/despues/pico.html`](resultados_cristian_k8s/despues/pico.html)

| Prueba | Peticiones | Errores | Media | P50 | P95 | P99 | Máx | req/s | RNF06 |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| PC01 POST /usuarios/auth/login | 139 | 0 (0.00 %) | 4431 | 4600 | 10000 | 11000 | 13131 | 2.31 | ⚠️ |
| PC02 POST /usuarios/auth/login (inválido -> 401) | 107 | 0 (0.00 %) | 4399 | 4400 | 8500 | 9000 | 10196 | 1.78 | ⚠️ |
| PC03 POST /usuarios/auth/register | 51 | 0 (0.00 %) | 4757 | 4600 | 9600 | 10000 | 10449 | 0.85 | ⚠️ |
| PC04 POST /usuarios/auth/verify | 209 | 0 (0.00 %) | 1870 | 650 | 6000 | 6500 | 6926 | 3.47 | ⚠️ |
| PC05 GET /usuarios/users | 180 | 0 (0.00 %) | 1979 | 780 | 6200 | 7800 | 9468 | 2.99 | ⚠️ |
| PC06 GET /usuarios/auth/me | 153 | 0 (0.00 %) | 1839 | 560 | 5900 | 6600 | 7458 | 2.54 | ⚠️ |
| PC07 GET /usuarios/roles | 112 | 0 (0.00 %) | 1667 | 1100 | 5200 | 7100 | 7446 | 1.86 | ⚠️ |
| PC08 GET /usuarios/users sin JWT (-> 401) | 92 | 0 (0.00 %) | 88 | 11 | 720 | 1700 | 1651 | 1.53 | ✅ |
| PC09 GET /catalogo/products | 282 | 0 (0.00 %) | 88 | 28 | 410 | 1400 | 2333 | 4.68 | ✅ |
| PC10 GET /catalogo/products?q= | 233 | 0 (0.00 %) | 77 | 24 | 470 | 860 | 1579 | 3.87 | ✅ |
| PC11 GET /catalogo/products?id_categoria= | 176 | 0 (0.00 %) | 82 | 25 | 480 | 920 | 1630 | 2.92 | ✅ |
| PC12 GET /catalogo/products?q=&id_categoria=&activo= | 133 | 0 (0.00 %) | 89 | 22 | 600 | 1300 | 2217 | 2.21 | ✅ |
| PC13 GET /catalogo/categories | 194 | 0 (0.00 %) | 54 | 21 | 180 | 1400 | 1613 | 3.22 | ✅ |
| PC14 GET /catalogo/products/{id} | 180 | 0 (0.00 %) | 97 | 23 | 480 | 1600 | 2291 | 2.99 | ✅ |
| PC15 Flujo POS categorías->filtro->detalle | 285 | 0 (0.00 %) | 122 | 21 | 790 | 1600 | 2378 | 4.73 | ✅ |

## Estrés por escalones — 50→100→200→300 usuarios, 120 s

Reporte interactivo: [`resultados_cristian_k8s/despues/estres.html`](resultados_cristian_k8s/despues/estres.html)

| Prueba | Peticiones | Errores | Media | P50 | P95 | P99 | Máx | req/s | RNF06 |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| PC01 POST /usuarios/auth/login | 712 | 0 (0.00 %) | 1545 | 480 | 5900 | 7600 | 11125 | 5.90 | ⚠️ |
| PC02 POST /usuarios/auth/login (inválido -> 401) | 509 | 0 (0.00 %) | 1520 | 450 | 5800 | 8900 | 10182 | 4.22 | ⚠️ |
| PC03 POST /usuarios/auth/register | 242 | 0 (0.00 %) | 1670 | 470 | 6100 | 8000 | 8343 | 2.01 | ⚠️ |
| PC04 POST /usuarios/auth/verify | 946 | 0 (0.00 %) | 545 | 39 | 3300 | 5100 | 6116 | 7.84 | ⚠️ |
| PC05 GET /usuarios/users | 936 | 0 (0.00 %) | 795 | 130 | 3900 | 6800 | 8046 | 7.76 | ⚠️ |
| PC06 GET /usuarios/auth/me | 744 | 0 (0.00 %) | 606 | 59 | 3300 | 6000 | 8049 | 6.17 | ⚠️ |
| PC07 GET /usuarios/roles | 444 | 0 (0.00 %) | 484 | 48 | 3100 | 4800 | 6119 | 3.68 | ⚠️ |
| PC08 GET /usuarios/users sin JWT (-> 401) | 507 | 0 (0.00 %) | 159 | 12 | 1100 | 2100 | 2526 | 4.20 | ✅ |
| PC09 GET /catalogo/products | 1468 | 0 (0.00 %) | 200 | 33 | 1200 | 2300 | 3377 | 12.17 | ✅ |
| PC10 GET /catalogo/products?q= | 1246 | 0 (0.00 %) | 184 | 28 | 1100 | 2200 | 3485 | 10.33 | ✅ |
| PC11 GET /catalogo/products?id_categoria= | 996 | 0 (0.00 %) | 205 | 28 | 1400 | 2400 | 3599 | 8.26 | ✅ |
| PC12 GET /catalogo/products?q=&id_categoria=&activo= | 746 | 0 (0.00 %) | 200 | 27 | 1200 | 2300 | 3403 | 6.18 | ✅ |
| PC13 GET /catalogo/categories | 968 | 0 (0.00 %) | 186 | 25 | 1100 | 2300 | 3547 | 8.02 | ✅ |
| PC14 GET /catalogo/products/{id} | 1037 | 0 (0.00 %) | 179 | 27 | 980 | 2200 | 3336 | 8.60 | ✅ |
| PC15 Flujo POS categorías->filtro->detalle | 1497 | 0 (0.00 %) | 198 | 26 | 1100 | 2200 | 3268 | 12.41 | ✅ |

## Spike — 20→250→20 usuarios, 75 s

Reporte interactivo: [`resultados_cristian_k8s/despues/spike.html`](resultados_cristian_k8s/despues/spike.html)

| Prueba | Peticiones | Errores | Media | P50 | P95 | P99 | Máx | req/s | RNF06 |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| PC01 POST /usuarios/auth/login | 141 | 0 (0.00 %) | 3139 | 2100 | 12000 | 13000 | 16189 | 1.87 | ⚠️ |
| PC02 POST /usuarios/auth/login (inválido -> 401) | 83 | 0 (0.00 %) | 3236 | 1900 | 11000 | 17000 | 17105 | 1.10 | ⚠️ |
| PC03 POST /usuarios/auth/register | 52 | 0 (0.00 %) | 2654 | 690 | 11000 | 14000 | 13668 | 0.69 | ⚠️ |
| PC04 POST /usuarios/auth/verify | 194 | 0 (0.00 %) | 1299 | 29 | 7200 | 13000 | 13854 | 2.58 | ⚠️ |
| PC05 GET /usuarios/users | 162 | 0 (0.00 %) | 1652 | 500 | 7100 | 13000 | 13546 | 2.15 | ⚠️ |
| PC06 GET /usuarios/auth/me | 167 | 0 (0.00 %) | 1537 | 82 | 8700 | 10000 | 10556 | 2.22 | ⚠️ |
| PC07 GET /usuarios/roles | 100 | 0 (0.00 %) | 1595 | 110 | 9800 | 12000 | 12069 | 1.33 | ⚠️ |
| PC08 GET /usuarios/users sin JWT (-> 401) | 103 | 0 (0.00 %) | 115 | 9 | 280 | 2800 | 3535 | 1.37 | ✅ |
| PC09 GET /catalogo/products | 350 | 0 (0.00 %) | 133 | 27 | 520 | 2900 | 3752 | 4.65 | ✅ |
| PC10 GET /catalogo/products?q= | 290 | 0 (0.00 %) | 122 | 25 | 470 | 2900 | 3976 | 3.85 | ✅ |
| PC11 GET /catalogo/products?id_categoria= | 226 | 0 (0.00 %) | 154 | 26 | 670 | 3700 | 4713 | 3.00 | ✅ |
| PC12 GET /catalogo/products?q=&id_categoria=&activo= | 158 | 0 (0.00 %) | 183 | 23 | 1200 | 3800 | 4011 | 2.10 | ✅ |
| PC13 GET /catalogo/categories | 211 | 0 (0.00 %) | 111 | 23 | 590 | 1700 | 3941 | 2.80 | ✅ |
| PC14 GET /catalogo/products/{id} | 187 | 0 (0.00 %) | 128 | 23 | 390 | 3000 | 3297 | 2.48 | ✅ |
| PC15 Flujo POS categorías->filtro->detalle | 315 | 0 (0.00 %) | 147 | 20 | 490 | 3100 | 3882 | 4.18 | ✅ |
