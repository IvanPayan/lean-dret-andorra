"""Descarga del Portal Jurídic el texto (versión que el portal sirve en /ID) y la ficha de situación (/ID_F)
de cada norma de data/vigente.json (o LISTA=prototipo.json). Guarda data/html/ID.html.gz e ID_F.html.gz. Reanudable.
Uso: python3 -I tools/descargar.py RAIZ [ID ...]
"""
import os, sys, json, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import comun

def main():
    raiz = sys.argv[1]
    ids = sys.argv[2:] or [n['id'] for n in json.load(open(os.path.join(raiz, 'data', os.environ.get('LISTA', 'vigente.json'))))]
    reg = os.path.join(raiz, 'data', 'descarga.log')
    for i in ids:
        for suf in os.environ.get('SUFIJOS', ',_F').split(','):
            c = os.path.join(raiz, 'data', 'html', i + suf + '.html.gz')
            nuevo = not os.path.exists(c)
            try: b = comun.en_cache(c, i + suf)
            except Exception as e:
                open(reg, 'a').write(f"{time.strftime('%Y-%m-%dT%H:%M:%S')}\t{i + suf}\tERROR {e}\n"); print(i + suf, 'ERROR', e, flush=True); continue
            if nuevo:
                open(reg, 'a').write(f"{time.strftime('%Y-%m-%dT%H:%M:%S')}\t{i + suf}\t{len(b)}\n")
            print(i + suf, len(b), 'descargado' if nuevo else 'en caché', flush=True)

if __name__ == '__main__':
    main()
