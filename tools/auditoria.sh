#!/bin/sh
# Comprueba que las demostraciones no hacen trampa: sin sorry, sin native_decide, sin axiomas propios,
# y que el teorema de cada norma solo usa los axiomas estándar de Lean. (Como tools/auditoria.sh de lean-spanish-law.)
set -e
cd "$(dirname "$0")/../lean"
if grep -rnE '\bsorry\b|native_decide|^\s*axiom\b|implemented_by|@\[extern' AdLaw AdLaw.lean; then
  echo "FALLO: construcción no permitida"; exit 1
fi
T=$(mktemp -d)/Auditoria.lean
{
  echo 'import AdLaw'
  for f in AdLaw/Normas/*.lean AdLaw/Cruzadas.lean; do
    [ -f "$f" ] || continue
    ns=$(grep -m1 '^namespace' "$f" | cut -d' ' -f2)
    grep '^theorem' "$f" | cut -d' ' -f2 | while read -r th; do echo "#print axioms $ns.$th"; done
  done
} > "$T"
lake env lean "$T" > "$T.out"
n=$(grep -c 'axioms\|does not depend' "$T.out")
if grep -v 'does not depend on any axioms' "$T.out" | grep -vE "depends on axioms: \[(propext|Classical.choice|Quot.sound)(, (propext|Classical.choice|Quot.sound))*\]"; then
  echo "FALLO: axioma no estándar"; exit 1
fi
echo "auditoría correcta: $n teoremas revisados, sin sorry, sin native_decide, solo axiomas estándar"
