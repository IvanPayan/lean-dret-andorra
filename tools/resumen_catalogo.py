"""Cuenta el catálogo por tipo de norma (deducido del título: es una heurística) y situación (color del botón).
Escribe results/catalogo_resumen.json y results/catalogo_resumen.md. Uso: python3 -I tools/resumen_catalogo.py RAIZ
"""
import os, sys, re, json, collections
raiz = sys.argv[1]
d = json.load(open(os.path.join(raiz, 'data', 'catalogo.json')))
vistos, F = set(), []
for f in d['filas']:
    if f['id'] not in vistos: vistos.add(f['id']); F.append(f)
def tipo(f):
    t, i = f['titulo'].lower(), f['id']
    if i == 'CONSTITUCIO': return 'Constitució'
    if not re.match(r'[A-Z]', i) or 'tiki-' in i: return 'Fila defectuosa en el portal'
    if t.startswith('correcció'): return 'Correcció d’errata'
    if 'text consolidat' in t[:80]: return 'Llei de text consolidat'
    if 'qualificada' in t[:70]: return 'Llei qualificada'
    if t.startswith('decret legislatiu'): return 'Decret legislatiu'
    if t.startswith(('llei', 'codi')): return 'Llei'
    if t.startswith('reglament'): return 'Reglament'
    if t.startswith('decret'): return 'Decret'
    return 'Otros'
SIT = ['vigente', 'aun_no_en_vigor', 'no_vigente', 'sin_seguimiento', 'desconocida']
c = collections.Counter((tipo(f), f['situacion']) for f in F)
tipos = sorted({k[0] for k in c}, key=lambda t: -sum(c[(t, s)] for s in SIT))
res = dict(filas=len(d['filas']), id_distintos=len(F), declarado_por_el_portal=sum(v or 0 for v in d['declarado'].values()),
           por_tipo={t: {s: c[(t, s)] for s in SIT} for t in tipos}, total={s: sum(c[(t, s)] for t in tipos) for s in SIT},
           por_any={a: n for a, n in sorted(collections.Counter(f['any_indice'] for f in F).items())})
json.dump(res, open(os.path.join(raiz, 'results', 'catalogo_resumen.json'), 'w'), ensure_ascii=False, indent=1)
L = ['| Tipo (por el título) | Verde: vigente | Amarillo: aún no en vigor | Rojo: no vigente | Azul: sin seguimiento | Total |', '|---|---:|---:|---:|---:|---:|']
for t in tipos: L.append(f"| {t} | " + ' | '.join(str(c[(t, s)]) for s in SIT[:4]) + f" | {sum(c[(t, s)] for s in SIT)} |")
L.append('| **Total** | ' + ' | '.join(f"**{res['total'][s]}**" for s in SIT[:4]) + f" | **{len(F)}** |")
open(os.path.join(raiz, 'results', 'catalogo_resumen.md'), 'w').write('\n'.join(L) + '\n')
print('\n'.join(L)); print(res['filas'], res['id_distintos'], res['declarado_por_el_portal'], res['total'])
