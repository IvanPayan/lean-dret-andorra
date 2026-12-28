"""Exporta la estructura de cada norma y sus remisiones internas a Lean (adaptación de tools/a_lean.py de
lean-spanish-law).

Para cada norma genera:
  def «ID» : Norma := {...}           -- artículos (clave, apartados, vacío, único) y citas
  theorem «ID».remisiones : bienFormada «ID» = true ∧ fallos «ID» = [...] := by decide +kernel

La lista de fallos del teorema es la que predice el detector en Python (corpus.py). Lean la recalcula con su
propia definición (AdLaw/Nucleo.lean): si no coinciden, el fichero no compila.
Uso: python3 -I tools/a_lean.py RAIZ
"""
import os, sys, re, json, gzip, csv, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import corpus

SUFIJOS = ['bis', 'ter', 'quater', 'quinquies', 'sexies', 'septies', 'octies', 'nonies', 'decies',
           'undecies', 'duodecies', 'terdecies', 'quaterdecies', 'quindecies',
           'sexdecies', 'septdecies', 'octodecies', 'novodecies', 'vicies', 'unvicies', 'duovicies',
           'tervicies', 'quatervicies', 'quinvicies', 'sexvicies', 'septvicies',
           'tris', 'quarter', 'sexties']
RE_CLAVE = re.compile(r'^(\d+)((?: (?:%s))*)$' % '|'.join(sorted(SUFIJOS, key=len, reverse=True)))

def codigo(clave):
    """Clave de artículo → número natural, inyectiva y monótona en (número, sufijos): la misma fórmula que en
    lean-spanish-law, código = ((número·1000)·32768 + sufijos)·64, con los sufijos en base 32 (bis=1, ter=2…)."""
    m = RE_CLAVE.match(clave)
    if not m or (m.group(1).startswith('0') and len(m.group(1)) > 1): return None
    sufs = m.group(2).split()
    if len(sufs) > 3: return None
    s = 0
    for x in sufs: s = s * 32 + SUFIJOS.index(x) + 1
    return ((int(m.group(1)) * 1000) * 32768 + s) * 64

ESTADO = {'ok': 'ok', 'ARTICULO_NO_EXISTE': 'articuloNoExiste', 'APARTADO_NO_EXISTE': 'apartadoNoExiste',
          'ARTICULO_SIN_CONTENIDO': 'sinContenido'}

def lit(s):
    return s.replace('-/', '- /').replace('/-', '/ -')

def lista(xs, ind='    '):
    if not xs: return '[]'
    return '[\n' + ',\n'.join(ind + x for x in xs) + ']'

def exportar(raiz, n, corte):
    """Un `def` y un teorema por cada cuerpo del documento que tenga artículos (casi siempre uno: el reglamento o la ley;
    a veces también el decreto que lo aprueba, unas instrucciones técnicas, unos estatutos)."""
    nid, titulo = n['id'], n.get('titulo', '')
    pag = gzip.open(os.path.join(raiz, 'data', 'html', nid + '.html.gz'), 'rt', encoding='utf-8', errors='replace').read()
    res, meta = corpus.analizar(nid, pag, titulo, n.get('propios', ()))
    con = [j for j, e in enumerate(meta['estructura']) if e]
    txt, mapa, raras_t, nc, nf, na = [], [], [], 0, 0, 0
    for j in con:
        todas = meta['estructura'][j]
        citas = [r for r in res if r['cuerpo'] == j and r['ambito'] in ('interna_explicita', 'interna_implicita')]
        claves = set(todas) | {r['art'] for r in citas}
        raras = sorted(k for k in claves if codigo(k) is None)
        cod = {k: codigo(k) for k in claves if codigo(k) is not None}
        for i, k in enumerate(raras): cod[k] = 10 ** 15 + i
        arts = []
        for k in sorted(todas, key=cod.get):
            d = todas[k]
            apts = sorted({int(a) for a in d[0]['apartados']}) if len(d) == 1 else []
            vac = all(x['sin_contenido'] for x in d)
            arts.append(f"⟨{cod[k]}, {apts}, {'true' if vac else 'false'}, {'true' if len(d) == 1 else 'false'}⟩")
        filas = sorted(((cod[r['art']], i, r, ESTADO[r['estado']]) for i, r in enumerate(citas)), key=lambda x: (x[0], x[1]))
        cits = [f"⟨{i}, {c}, {('some ' + r['apt']) if r['apt'] else 'none'}, {'true' if r['ambito'] == 'interna_explicita' else 'false'}⟩"
                for c, i, r, e in filas]
        fallos = [(i, r, e) for c, i, r, e in filas if e != 'ok']
        nombre = nid if len(con) == 1 else f'{nid}_c{j}'
        nom = f'«{nombre}»'
        tc = titulo + (f" — cuerpo {j}: {meta['cuerpos'][j]['tit'] or 'texto principal'}" if len(con) > 1 else '')
        txt += [f'/-- {lit(tc)} (texto servido por el Portal Jurídic el {corte}) -/',
                f'def {nom} : Norma where', f'  articulos := {lista(arts)}', f'  citas := {lista(cits)}', '']
        d = [f'/-- {lit(tc)}', '', f'{len(citas)} remisiones internas, {len(fallos)} no resuelven' + ('.' if not fallos else ':')]
        for i, r, e in fallos:
            d.append(f"* cita {i}: {lit(r['desde'])} → «{lit(r['cita'])}» ({'explícita' if r['ambito'] == 'interna_explicita' else 'implícita'}): `{e}`")
        d[-1] += ' -/'
        txt += d
        txt.append(f"theorem {nom}.remisiones : bienFormada {nom} = true ∧ fallos {nom} = {lista([f'⟨{i}, .{e}⟩' for i, r, e in fallos], '      ')} := by")
        txt += ['  decide +kernel', '']
        mapa += [dict(norma=nid, cuerpo=j, nombre_lean=nombre, cita=i, desde=r['desde'], texto=r['cita'], art=r['art'], apt=r['apt'],
                      ambito=r['ambito'], estado_lean=e, contexto=r['contexto']) for c, i, r, e in filas]
        raras_t += raras; nc += len(citas); nf += len(fallos); na += len(arts)
    return dict(nid=nid, lean='\n'.join(txt), raras=raras_t, ncitas=nc, nfallos=nf, narts=na, mapa=mapa, ncuerpos=len(con))

def modulo(nid):
    return 'N' + re.sub(r'\W', '_', nid)

def main():
    raiz = sys.argv[1]
    destino = os.path.join(raiz, 'lean', 'AdLaw', 'Normas')
    os.makedirs(destino, exist_ok=True)
    for f in os.listdir(destino):
        if f.endswith('.lean'): os.remove(os.path.join(destino, f))
    fechas = {l.split('\t')[1]: l.split('\t')[0][:10] for l in open(os.path.join(raiz, 'data', 'descarga.log')) if l.strip()}
    out = []
    for n in corpus.cargar_lista(raiz):
        if not os.path.exists(os.path.join(raiz, 'data', 'html', n['id'] + '.html.gz')): continue
        r = exportar(raiz, n, fechas.get(n['id'], '?'))
        cab = ['import AdLaw.Nucleo', '', "/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).",
               '    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.',
               '    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/', '',
               'set_option maxRecDepth 200000', 'set_option maxHeartbeats 0', 'namespace AdLaw.Normas', 'open AdLaw', '']
        open(os.path.join(destino, modulo(n['id']) + '.lean'), 'w', encoding='utf-8').write('\n'.join(cab) + '\n' + r['lean'] + '\nend AdLaw.Normas\n')
        out.append(r)
    extra = 'import AdLaw.Cruzadas\n' if os.path.exists(os.path.join(raiz, 'lean', 'AdLaw', 'Cruzadas.lean')) else ''
    open(os.path.join(raiz, 'lean', 'AdLaw.lean'), 'w').write('import AdLaw.Nucleo\n' + ''.join(f'import AdLaw.Normas.{modulo(r["nid"])}\n' for r in out) + extra)
    with open(os.path.join(raiz, 'lean', 'citas_lean.csv'), 'w', newline='', encoding='utf-8') as f:
        w = csv.DictWriter(f, ['norma', 'cuerpo', 'nombre_lean', 'cita', 'desde', 'texto', 'art', 'apt', 'ambito', 'estado_lean', 'contexto'])
        w.writeheader()
        for r in out:
            for x in r['mapa']: w.writerow(x)
    for r in out:
        if r['raras']:
            print(f"{r['nid']}: {r['narts']} artículos, {r['ncitas']} remisiones comprobadas, {r['nfallos']} no resuelven"
                  + (f"; claves fuera de patrón: {r['raras']}" if r['raras'] else ''))
    print(len(out), 'normas;', sum(r['narts'] for r in out), 'artículos;', sum(r['ncitas'] for r in out), 'remisiones comprobadas;',
          sum(r['nfallos'] for r in out), 'no resuelven;', sum(1 for r in out if not r['narts']), 'normas sin artículos;', sum(r['ncuerpos'] for r in out), 'teoremas')

if __name__ == '__main__':
    main()
