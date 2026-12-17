"""Lee la «Fitxa de situació» (/ID_F) de cada norma del prototipo: fechas, versiones que guarda el portal
(con su fecha de entrada en vigor), normas que la modifican y norma que la deroga.
Escribe results/fichas.json. Uso: python3 -I tools/fichas.py RAIZ
"""
import os, sys, re, json, gzip, html
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import corpus

def limpio(s):
    return re.sub(r'\s+', ' ', html.unescape(re.sub(r'<[^>]+>', ' ', s))).strip()

def ficha(pag):
    m = re.search(r"<div class='fitxa' id='fitx'>(.*?)</article>", pag, re.S)
    f = m.group(1) if m else ''
    datos = {limpio(a).rstrip(':'): limpio(b) for a, b in re.findall(r'<tr>\s*<td[^>]*>(.*?)</td>\s*<td[^>]*>(.*?)</td>\s*</tr>', f, re.S)}
    vers = [dict(id=i, etiqueta=limpio(e), entrada_vigor=limpio(v)) for i, e, v in
            re.findall(r'<td[^>]*><a href="([^"]+)"[^>]*>(.*?)</a></td>\s*<td[^>]*>(.*?)</td>', f, re.S)]
    bloques = {}
    marcas = list(re.finditer(r"<span class='h4'>(.*?)</span>", f, re.S))
    for i, mk in enumerate(marcas):
        antes = re.findall(r"<div class='(mostra|amaga)'", f[:mk.start()])
        if not antes or antes[-1] != 'mostra': continue      # los bloques «amaga» son la plantilla vacía de la ficha
        cuerpo = f[mk.end():marcas[i + 1].start() if i + 1 < len(marcas) else len(f)]
        bloques[limpio(mk.group(1)).rstrip(':')] = [dict(id=x, titulo=html.unescape(t)) for x, t in re.findall(r'<a href="([^"]+)" title="([^"]*)"', cuerpo)]
    # formato antiguo de la ficha: «<h4>Inclou modificacions de:</h4><ul>…»
    hs = list(re.finditer(r'<h4[^>]*>(.*?)</h4>', f, re.S))
    for i, h in enumerate(hs):
        nombre = limpio(h.group(1)).rstrip(':')
        if not re.match(r'(Inclou|Derogat|Aprovat|Modificat|Reempla|Substitu|Desenvolupa)', nombre): continue
        cuerpo = f[h.end():hs[i + 1].start() if i + 1 < len(hs) else len(f)]
        bloques.setdefault(nombre, [dict(id=x, titulo=html.unescape(t)) for x, t in re.findall(r'<a href="([^"]+)" title="([^"]*)"', cuerpo)])
    return dict(datos={k: v for k, v in datos.items() if k not in ('Número de la versió',)}, versiones=vers, relaciones=bloques)

if __name__ == '__main__':
    raiz = sys.argv[1]
    out = {}
    for n in corpus.cargar_lista(raiz):
        if not os.path.exists(os.path.join(raiz, 'data', 'html', n['id'] + '_F.html.gz')): continue
        pag = gzip.open(os.path.join(raiz, 'data', 'html', n['id'] + '_F.html.gz'), 'rt', encoding='utf-8', errors='replace').read()
        out[n['id']] = ficha(pag)
        r = out[n['id']]
        if len(sys.argv) > 2: print(n['id'], '| versiones:', len(r['versiones']), '|', {k: len(v) for k, v in r['relaciones'].items()}, '|', r['datos'])
    json.dump(out, open(os.path.join(raiz, 'results', 'fichas.json'), 'w'), ensure_ascii=False, indent=1)
