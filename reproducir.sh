#!/bin/sh
# Rehace el análisis de las normas vigentes (data/vigente.json). Con LISTA=prototipo.json, solo las 7 del prototipo. Con --desde-cero borra lo descargado y lo vuelve a pedir al Portal Jurídic
# (unas 1.800 peticiones, una cada 10 s: unas 5 horas; reanudable). Sin argumentos reutiliza data/indice y data/html.
# Requisitos: Python 3.9+ (solo biblioteca estándar) y elan (Lean 4.36, sin Mathlib). Véase PLAN.md.
set -e
cd "$(dirname "$0")"
if [ "$1" = "--desde-cero" ]; then
  rm -rf data/indice data/html data/descarga.log data/catalogo.json
fi
mkdir -p data/indice data/html results
python3 -I tools/catalogo.py . > data/catalogo.log     # catálogo del portal (índice por años)
python3 -I tools/resumen_catalogo.py . > /dev/null     # recuento por tipo y situación → results/catalogo_resumen.*
python3 -I tools/descargar.py .                        # texto y ficha de las normas de data/vigente.json
python3 -I tools/corpus.py . > /dev/null               # estructura y remisiones → results/citas.csv, candidatos.csv, counts.json
python3 -I tools/fichas.py . > /dev/null               # versiones y modificaciones → results/fichas.json
python3 -I tools/a_lean.py .                           # datos y teoremas → lean/AdLaw/Normas/
python3 -I tools/cruzadas.py .                         # remisiones entre normas → results/cruzadas.*, lean/AdLaw/Cruzadas.lean
python3 -I tools/revision.py .                         # veredictos a mano (data/veredictos.tsv) → data/revision_fallos.tsv
python3 -I tools/explorador.py .                       # página para consultarlas → results/explorador.html
(cd lean && lake build)
tools/auditoria.sh
python3 -I tools/mutaciones.py .
python3 -I tools/sumas.py .
