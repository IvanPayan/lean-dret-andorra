"""Genera results/explorador.html: una página para buscar las remisiones que no resuelven y su revisión.
Lee data/revision_fallos.tsv, lean/citas_lean.csv (contexto), data/vigente.json (títulos) y results/counts.json,
y rellena tools/explorador.plantilla.html. (Como el explorador de lean-spanish-law.) Uso: python3 -I tools/explorador.py RAIZ
"""
import csv, json, os, sys
raiz = sys.argv[1]
R = lambda *p: os.path.join(raiz, *p)
ctx = {(x['nombre_lean'], x['cita']): x['contexto'] for x in csv.DictReader(open(R('lean', 'citas_lean.csv'), encoding='utf-8'))}
tit = {v['id']: v['titulo'] for v in json.load(open(R('data', 'vigente.json'), encoding='utf-8'))}
CAMPOS = ['norma', 'classe', 'desde', 'cita', 'art', 'apt', 'tipus', 'ambit', 'veredicte', 'motiu', 'origen', 'context', 'nota']
filas, titulos = [], {}
for r in csv.DictReader(open(R('data', 'revision_fallos.tsv'), encoding='utf-8'), delimiter='\t'):
    base = r['norma'].split('_c')[0]
    titulos[r['norma']] = tit[base]
    classe = {'L': 'Llei', 'R': 'Reglament'}.get(base[0], 'Altres')
    filas.append([r['norma'], classe, r['desde'], r['texto'], r['art'], r['apt'], r['estado'], r['ambito'], r['veredicto'], r['motivo'],
                  r['origen'], ctx[(r['norma'], r['cita'])], r['nota']])
errores = [f for f in filas if f[8] == 'R']
html = open(R('tools', 'explorador.plantilla.html'), encoding='utf-8').read()
html = html.replace('/*DATOS*/[]', json.dumps(dict(campos=CAMPOS, filas=filas, titulos=titulos), ensure_ascii=False, separators=(',', ':')))
for k, v in dict(errors=len(errores), normes=len({f[0] for f in errores}), corpus=len(tit), total=len(filas)).items():
    assert '$' + k in html; html = html.replace('$' + k, str(v))
open(R('results', 'explorador.html'), 'w', encoding='utf-8').write(html)
print(len(filas), 'remisiones en el explorador;', len(errores), 'errores confirmados en', len({f[0] for f in errores}), 'normas')
