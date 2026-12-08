"""Compara dos corridas de las 15 pruebas de Cristian (antes / después de optimizar).

Uso:
    python3 performance-tests/comparar_cristian.py \
        resultados_cristian_k8s/antes resultados_cristian_k8s/despues COMPARATIVA_K8S_CRISTIAN.md

Las rutas son relativas a performance-tests/. Solo usa la librería estándar.
"""
import csv
import sys
from datetime import datetime
from pathlib import Path

BASE = Path(__file__).resolve().parent
SCENARIOS = [
    ("normal", "Carga normal (30 usuarios, 60 s)"),
    ("pico", "Carga pico (100 usuarios, 60 s)"),
    ("estres", "Estrés por escalones (50→300 usuarios, 120 s)"),
    ("spike", "Spike (20→250→20 usuarios, 75 s)"),
    ("resistencia", "Resistencia (40 usuarios, 180 s)"),
]


def load(directory, scenario):
    path = BASE / directory / f"{scenario}_stats.csv"
    if not path.exists():
        return None
    with path.open(newline="", encoding="utf-8") as fh:
        return {row["Name"]: row for row in csv.DictReader(fh)}


def num(row, key):
    value = (row or {}).get(key) or "0"
    return float(value) if value != "N/A" else 0.0


def pc_aggregate(rows):
    """Métricas solo de las filas PC01-PC15 (excluye SETUP): total, errores, media ponderada, P95 máx., req/s."""
    pcs = [r for name, r in rows.items() if name.startswith("PC")]
    reqs = sum(num(r, "Request Count") for r in pcs)
    fails = sum(num(r, "Failure Count") for r in pcs)
    avg = sum(num(r, "Average Response Time") * num(r, "Request Count") for r in pcs) / reqs if reqs else 0
    rps = sum(num(r, "Requests/s") for r in pcs)
    return reqs, fails, avg, rps


def delta(before, after, lower_is_better=True):
    if before == 0:
        return "—"
    change = (after - before) / before * 100
    good = change < 0 if lower_is_better else change > 0
    arrow = "mejora" if good else ("igual" if abs(change) < 1 else "empeora")
    return f"{change:+.0f} % ({arrow})"


def main():
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    antes, despues, output = sys.argv[1:]
    lines = [
        "# Comparativa antes / después de optimizaciones — Cristian Bermúdez",
        "",
        f"_Generado con `comparar_cristian.py` el {datetime.now():%Y-%m-%d %H:%M}._",
        "",
        f"- **Antes:** `{antes}`",
        f"- **Después:** `{despues}`",
        "",
        "Métricas agregadas por Locust (incluyen las filas `SETUP` de login inicial). Tiempos en ms.",
        "",
        "## Resumen por escenario",
        "",
        "| Escenario | Métrica | Antes | Después | Cambio |",
        "| :--- | :--- | ---: | ---: | :--- |",
    ]
    detail = []
    for scenario, title in SCENARIOS:
        a, d = load(antes, scenario), load(despues, scenario)
        if not a or not d:
            continue
        aa, da = a["Aggregated"], d["Aggregated"]
        a_reqs, a_fails, _, _ = pc_aggregate(a)
        d_reqs, d_fails, _, _ = pc_aggregate(d)
        metrics = [
            ("Peticiones", num(aa, "Request Count"), num(da, "Request Count"), False, "{:.0f}"),
            ("Throughput (req/s)", num(aa, "Requests/s"), num(da, "Requests/s"), False, "{:.1f}"),
            ("Tiempo medio", num(aa, "Average Response Time"), num(da, "Average Response Time"), True, "{:.0f}"),
            ("P50", num(aa, "50%"), num(da, "50%"), True, "{:.0f}"),
            ("P95", num(aa, "95%"), num(da, "95%"), True, "{:.0f}"),
            ("P99", num(aa, "99%"), num(da, "99%"), True, "{:.0f}"),
            ("Errores PC01-PC15 (%)", 100 * a_fails / a_reqs if a_reqs else 0,
             100 * d_fails / d_reqs if d_reqs else 0, True, "{:.2f}"),
        ]
        for i, (label, before, after, lower, fmt) in enumerate(metrics):
            lines.append(
                f"| {title if i == 0 else ''} | {label} | {fmt.format(before)} | {fmt.format(after)} | "
                f"{delta(before, after, lower)} |"
            )

        detail += [
            "",
            f"## {title}: P95 por prueba",
            "",
            "| Prueba | P95 antes | P95 después | Cambio | Errores antes | Errores después |",
            "| :--- | ---: | ---: | :--- | ---: | ---: |",
        ]
        for name in sorted(n for n in a if n.startswith("PC")):
            ra, rd = a.get(name), d.get(name)
            detail.append(
                f"| {name} | {num(ra, '95%'):.0f} | {num(rd, '95%'):.0f} | {delta(num(ra, '95%'), num(rd, '95%'))} | "
                f"{num(ra, 'Failure Count'):.0f} | {num(rd, 'Failure Count'):.0f} |"
            )

    (BASE / output).write_text("\n".join(lines + detail) + "\n", encoding="utf-8")
    print(f"Escrito performance-tests/{output}")


if __name__ == "__main__":
    main()
