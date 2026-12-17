"""Catálogo del Portal Jurídic: una fila por documento, a partir de su «Índex per anys».

Pide /IndexPerAnys una vez por año (formulario del propio portal) y guarda cada respuesta en data/indice/.
Escribe data/catalogo.json: id, título, situación (color del botón), fechas de documento, publicación y vigor.
Uso: python3 -I tools/catalogo.py RAIZ
"""
import os, sys, re, json, html, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import comun

FILA = re.compile(r'<tr><td class="auto"[^>]*>\s*(?:<img src="(dl\d+)">)?(?:\s|<br\s*/?>)*</td><td[^>]*>\s*<a href="([^"]+)" title="([^"]*)"[^>]*>(.*?)</a>'
                  r'.*?</td><td[^>]*>(.*?)</td><td[^>]*>(.*?)</td><td[^>]*>(.*?)</td></tr>', re.S)

def main():
    raiz = sys.argv[1]
    ind = os.path.join(raiz, 'data', 'indice')
    portada = comun.en_cache(os.path.join(ind, 'formulario.html.gz'), 'IndexPerAnys').decode('utf-8', 'replace')
    sel = re.search(r'<select id="f_6".*?</select>', portada, re.S).group(0)
    anys = [a for a in re.findall(r'<option value="([^"]+)"', sel)]
    filas, declarado, iconos = [], {}, {}
    for a in anys:
        p = comun.en_cache(os.path.join(ind, re.sub(r'\W', '_', a) + '.html.gz'), 'IndexPerAnys',
                           dict(mapview='n', trackerId='1', iTrackerFilter='1', f_6=a, filter='Cerca')).decode('utf-8', 'replace')
        m = re.search(r'Ítems trobats: <span[^>]*>(\d+)</span>', p)
        declarado[a] = int(m.group(1)) if m else None
        n = 0
        for ico, pid, tit, _, fdoc, fpub, fvig in FILA.findall(p):
            filas.append(dict(id=pid, titulo=html.unescape(tit), icono=ico, any_indice=a, fecha_documento=fdoc.strip(),
                              fecha_publicacion=fpub.strip(), entrada_vigor=fvig.strip()))
            n += 1
        print(a, 'declarados', declarado[a], 'leídos', n, flush=True)
    # el color de cada icono es el nombre del fichero que sirve el portal (Verd/Vermell/Blau/Groc)
    cache = os.path.join(ind, 'iconos.json')
    if os.path.exists(cache): iconos = json.load(open(cache))
    for ico in sorted({f['icono'] for f in filas if f['icono']}):
        if ico not in iconos:
            _, cab = comun.pedir(ico)
            m = re.search(r'filename="([^"]+)"', cab.get('Content-Disposition', ''))
            iconos[ico] = m.group(1) if m else ''
            json.dump(iconos, open(cache, 'w'), indent=1)
    color = {'Verd': 'vigente', 'Vermell': 'no_vigente', 'Blau': 'sin_seguimiento', 'Groc': 'aun_no_en_vigor'}
    for f in filas:
        f['situacion'] = next((v for k, v in color.items() if iconos.get(f['icono'], '').startswith(k)), 'desconocida')
    json.dump(dict(filas=filas, declarado=declarado, iconos=iconos), open(os.path.join(raiz, 'data', 'catalogo.json'), 'w'),
              ensure_ascii=False, indent=1)
    c = collections.Counter((f['id'][:1] if re.match(r'[A-Z]\d{8}', f['id']) else 'otro', f['situacion']) for f in filas)
    print(len(filas), 'documentos;', len({f['id'] for f in filas}), 'id distintos')
    for k, v in sorted(c.items()): print(k, v)

if __name__ == '__main__':
    main()
