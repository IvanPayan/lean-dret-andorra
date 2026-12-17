"""Huella SHA-256 del contenido de cada página descargada (solo el bloque #page-data, que es el texto de la norma
o de la ficha; el resto de la página es plantilla del portal y cambia entre peticiones). Escribe data/SHA256_corpus.txt.
Uso: python3 -I tools/sumas.py RAIZ
"""
import os, sys, re, gzip, glob, hashlib
raiz = sys.argv[1]
lin = []
for f in sorted(glob.glob(os.path.join(raiz, 'data', 'html', '*.html.gz'))):
    pag = gzip.open(f, 'rb').read()
    m = re.search(rb'id="page-data"[^>]*>(.*?)</article>', pag, re.S)
    lin.append(f"{hashlib.sha256(m.group(1) if m else pag).hexdigest()}  {os.path.basename(f)[:-8]}")
open(os.path.join(raiz, 'data', 'SHA256_corpus.txt'), 'w').write('\n'.join(lin) + '\n')
print(len(lin), 'huellas en data/SHA256_corpus.txt')
