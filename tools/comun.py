"""Descarga educada del Portal Jurídic del Principat d'Andorra (portaljuridicandorra.ad).

robots.txt del portal (leído el 16/12/2026): Crawl-Delay 10; prohíbe /tiki-index.php, /tiki-print.php*,
/*display=print*, /*sort_mode=*, /*offset=0*… Aquí solo se piden URL «limpias» (/IDENTIFICADOR, /IndexPerAnys)
y nunca más de una cada PAUSA segundos. Lo ya descargado no se vuelve a pedir.
"""
import os, time, gzip, fcntl, tempfile, urllib.request, urllib.parse

BASE = 'https://www.portaljuridicandorra.ad/'
UA = 'lean-dret-andorra/0.1 (auditoria academica de remisiones; una peticion cada 10 s)'
PAUSA = float(os.environ.get('PAUSA', '10'))
CERROJO = os.path.join(tempfile.gettempdir(), 'ad-remissions.cerrojo')   # compartido por todos los procesos de esta máquina

def pedir(ruta, datos=None):
    """GET (o POST si hay `datos`). Una sola petición a la vez en toda la máquina y PAUSA segundos entre el final
    de una y el principio de la siguiente. Devuelve (bytes, cabeceras)."""
    cuerpo = urllib.parse.urlencode(datos).encode() if datos else None
    req = urllib.request.Request(BASE + ruta, data=cuerpo, headers={'User-Agent': UA})
    with open(CERROJO, 'a+') as c:
        fcntl.flock(c, fcntl.LOCK_EX)
        c.seek(0)
        try: ultima = float(c.read().strip() or 0)
        except ValueError: ultima = 0.0
        espera = PAUSA - (time.time() - ultima)
        if espera > 0: time.sleep(espera)
        try:
            with urllib.request.urlopen(req, timeout=300) as r:
                return r.read(), dict(r.headers)
        finally:
            c.seek(0); c.truncate(); c.write(str(time.time())); c.flush()

def en_cache(camino, ruta, datos=None):
    """Lee `camino` (.gz) si existe; si no, lo descarga y lo guarda."""
    if os.path.exists(camino):
        return gzip.open(camino, 'rb').read()
    b, _ = pedir(ruta, datos)
    os.makedirs(os.path.dirname(camino), exist_ok=True)
    with gzip.open(camino + '.tmp', 'wb') as f: f.write(b)
    os.replace(camino + '.tmp', camino)
    return b
