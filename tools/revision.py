"""Une los veredictos puestos a mano (data/veredictos.tsv, por norma + artículo + apartado citados) con las remisiones
que Lean deja sin resolver (lean/citas_lean.csv) y escribe data/revision_fallos.tsv, una fila por cita.
Falla si queda alguna cita sin veredicto o algún veredicto sin cita.
Uso: python3 -I tools/revision.py RAIZ
"""
import csv, os, sys, collections
raiz = sys.argv[1]
ver = {}
for r in csv.DictReader(open(os.path.join(raiz, 'data', 'veredictos.tsv'), encoding='utf-8'), delimiter='\t'):
    ver[(r['norma'], r['art'], r['apt'])] = r
filas, usados, sin = [], set(), []
for x in csv.DictReader(open(os.path.join(raiz, 'lean', 'citas_lean.csv'), encoding='utf-8')):
    if x['estado_lean'] == 'ok': continue
    k = (x['nombre_lean'], x['art'], x['apt'])
    if k not in ver: sin.append(k); continue
    usados.add(k); v = ver[k]
    filas.append(dict(norma=x['nombre_lean'], cita=x['cita'], desde=x['desde'], texto=x['texto'], art=x['art'], apt=x['apt'],
                      estado=x['estado_lean'], ambito=x['ambito'], veredicto=v['veredicto'], motivo=v['motivo'], origen=v.get('origen', ''), nota=v['nota']))
if sin or set(ver) - usados:
    sys.exit(f'sin veredicto: {sorted(set(sin))}\nveredictos sobrantes: {sorted(set(ver) - usados)}')
with open(os.path.join(raiz, 'data', 'revision_fallos.tsv'), 'w', newline='', encoding='utf-8') as f:
    w = csv.DictWriter(f, list(filas[0]), delimiter='\t'); w.writeheader(); w.writerows(filas)
c = collections.Counter(r['veredicto'] for r in filas)
print(len(filas), 'remisiones sin resolver;', dict(sorted(c.items())), ';', len({r['norma'] for r in filas}), 'normas')
print(dict(collections.Counter((r['veredicto'], r['motivo']) for r in filas)))
