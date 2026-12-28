"""Remisiones internas en el texto consolidado de las normas andorranas (Portal Jurídic del Principat d'Andorra).

Para cada norma (data/html/ID.html.gz, la página /ID del portal) separa los preceptos por sus encabezados
(«Article 12 bis. …», «Disposició transitòria primera»), detecta las citas a artículos en catalán
(«article 15.5», «apartat 2 de l'article 62», «articles 3, 5 i 22») que no van seguidas de otra norma y las
resuelve contra los artículos y apartados de la propia norma.

Es el equivalente de tools/corpus.py de lean-spanish-law, rehecho para el HTML del portal (no hay XML con
bloques ni versiones) y para el catalán. Es una heurística, no una prueba: los candidatos hay que revisarlos.
Uso: python3 -I tools/corpus.py RAIZ [ID ...]
"""
import re, sys, os, json, gzip, html, csv, collections

SUFA = (r'(?:bis|ter|tris|qu[aà]ter|quarter|quinquies|sexies|sexties|septies|octies|nonies|decies|'
        r'undecies|duodecies|terdecies|quaterdecies|quindecies|sexdecies|septdecies|octodecies|novodecies|'
        r'vicies|unvicies|duovicies|tervicies|quatervicies|quinvicies|sexvicies|septvicies)\b')
SUFS = rf'(?:[\s-]{SUFA})+'
ITEM = rf'\d+(?:{SUFS})?(?:\.\d+)*(?:\.?\s?[a-z]\))?'
SEP = r'(?:\s*,\s*|\s+(?:i|o|a|al|fins\s+a|fins\s+a\s+l[’\']|fins\s+al)\s+|\s*,\s*(?:i|o)\s+)'
CIT = re.compile(rf'\b(?P<kw>[Aa]rticles?|[Aa]rts?\.)\s+(?P<lst>{ITEM}(?:{SEP}{ITEM})*)')
# «apartat 2 de l'article 62», «apartats 1 i 2 de l’article 5», «punt 3 de l'article 8»
APT = re.compile(rf'\b(?:apartats?|punts?|par[àa]grafs?)\s+(?P<apts>\d+(?:(?:\s*,\s*|\s+[io]\s+)\d+)*)\s+de\s+l[’\']\s?article\s+(?P<art>\d+(?:{SUFS})?)')
# «article 62, apartat 2»
ART_APT = re.compile(rf'\b[Aa]rticle\s+(?P<art>\d+(?:{SUFS})?)\s*,\s*(?:apartats?|punts?|par[àa]grafs?)\s+(?P<apts>\d+(?:(?:\s*,\s*|\s+[io]\s+)\d+)*)')
PROPIA = r'(?:aquesta|aquest|la\s+present|el\s+present|present)\b'
DE = r'(?:de\s+la|de\s+les|del|dels|de\s+l[’\']|d[’\']|de)'
INTERNA = re.compile(rf'^\s*,?\s*(?:de\s+|del\s+|d[’\']\s?){PROPIA}', re.I)
EXTERNA = re.compile(rf'^\s*,?\s*{DE}\s*(?!{PROPIA})\S', re.I)
OTRA_NORMA = re.compile(r'^[^.;:]{0,90}?\b' + DE + r'\s*(?:Directiva|Reglament\b|Llei\b|Decret|Codi\b|Constituci[óo]|[Tt]ext\s+ref[óo]s|[Tt]ext\s+consolidat|Estatut|Conveni|Tractat|Acord\b|Ordinaci[óo]|'
                        r'esmentad[ae]|dit[ae]?\b|mateix[ae]?\b|referid[ae])')
PRE_AMBIG = re.compile(r'(?:\bseu|\bseva|\bseus|\bseves|\bllurs?|\bquals?)\s*$', re.I)
MODIFICA = re.compile(r'queda\s+redactat|queden\s+redactat|[Ee]s\s+modifi(?:ca|quen)|[Ss][’\']afeg(?:eix|eixen)|[Ss][’\']introdu(?:eix|eixen)|[Ss]e\s+suprim(?:eix|eixen)|'
                      r'[Ee]s\s+suprim(?:eix|eixen)|nova\s+redacci[óo]|ha\s+de\s+dir\s+el\s+seg[üu]ent|[Ss][’\']inclou\s+un|[Ss][’\']addicion(?:a|en)|queda\s+numerat|[Mm]odificaci[óo]\s+de\s+(?:la|el|l[’\']|els|les)\b|[Ss][’\']incorpor(?:a|en)|[Ee]s\s+deroga|[Ee]s\s+dona\s+una\s+nova')
SIN_CONTENIDO = re.compile(r'^\s*[\(\[]?\s*(?:Derogat|Derogada|Suprimit|Suprimida|Sense\s+contingut|Anul·lat|Anul·lada)\b', re.I)
APT_VACIO = re.compile(r'^\s*(\d+)\.\s*[\(\[]?\s*(?:Derogat|Suprimit|Sense\s+contingut|Anul·lat)\s*[\)\]]?\.?\s*$', re.I)

ORD = {'primer': 1, 'primera': 1, 'segon': 2, 'segona': 2, 'tercer': 3, 'tercera': 3, 'quart': 4, 'quarta': 4,
       'cinquè': 5, 'cinquena': 5, 'sisè': 6, 'sisena': 6, 'setè': 7, 'setena': 7, 'vuitè': 8, 'vuitena': 8, 'novè': 9, 'novena': 9,
       'desè': 10, 'desena': 10, 'onzè': 11, 'onzena': 11, 'dotzè': 12, 'dotzena': 12, 'tretzè': 13, 'tretzena': 13, 'catorzè': 14, 'catorzena': 14,
       'quinzè': 15, 'quinzena': 15, 'setzè': 16, 'setzena': 16, 'dissetè': 17, 'dissetena': 17, 'divuitè': 18, 'divuitena': 18,
       'dinovè': 19, 'dinovena': 19, 'vintè': 20, 'vintena': 20}

def norm_art(s):
    s = re.sub(r'\s+', ' ', s.strip().lower().replace('-', ' '))
    return s.replace('quàter', 'quater')

def texto(p):
    return html.unescape(re.sub(r'<[^>]+>', '', p)).replace('\xad', '').replace(' ', ' ')

def clave_titulo(tit):
    """«Article 12 bis. Objecte» → '12 bis'; «Article primer» → '1'. None si no es un artículo numerado."""
    t = tit.strip()
    m = re.match(rf'Art(?:icle\.?|\.)\s*(\d+(?:{SUFS})?)(?=$|[\s.:,;\-–—(])', t, re.I)
    if m: return norm_art(m.group(1))
    m = re.match(r'Art(?:icle|\.)\s+([A-Za-zàèéíòóúç]+)\b', t)
    if m and m.group(1).lower() in ORD: return str(ORD[m.group(1).lower()])
    return None

ENC = re.compile(r'<h([1-6])\b[^>]*>(.*?)</h\1>', re.S)
NOTA = re.compile(r'<img\b[^>]*\btitle="([^"]*)"[^>]*>', re.S)

def cargar(pag):
    """Página del portal → lista de unidades {nivel, tit, notas, paras}. Solo el contenido de la norma (#page-data),
    sin el índice (#toc)."""
    m = re.search(r'id="page-data"[^>]*>(.*?)</article>', pag, re.S)
    cuerpo = m.group(1) if m else pag
    cuerpo = re.sub(r"<div id='toc'>.*?<!--toc--></div>", '', cuerpo, flags=re.S)
    cuerpo = re.sub(r'<script.*?</script>', '', cuerpo, flags=re.S)
    unidades, pos = [], 0
    encs = list(ENC.finditer(cuerpo))
    for i, e in enumerate(encs):
        fin = encs[i + 1].start() if i + 1 < len(encs) else len(cuerpo)
        bruto = cuerpo[e.end():fin]
        notas = [html.unescape(x).strip() for x in NOTA.findall(e.group(2))] + [html.unescape(x).strip() for x in NOTA.findall(bruto)]
        tit = re.sub(r'\s+', ' ', texto(e.group(2))).strip()
        paras = [re.sub(r'[ \t]+', ' ', texto(x)).strip() for x in re.split(r'<br\s*/?>|</p>|</div>|</li>|</tr>', bruto)]
        unidades.append(dict(nivel=int(e.group(1)), tit=tit, notas=notas, paras=[p for p in paras if p]))
    return unidades

def es_precepto(tit):
    return bool(re.match(r'(?:Art(?:icle\.?|\.)\s|Disposici(?:[óo]|ons)\s+(?:addicional|transit[òo]ri|final|derogat[òo]ri|[úu]nica))', tit, re.I))

def items(lst):
    out, prev = [], None
    for it in re.split(SEP, lst):
        m = re.match(rf'(\d+(?:{SUFS})?)((?:\.\d+)*)(?:\.?\s?([a-z])\))?', it or '')
        if not m: continue
        art, apt = norm_art(m.group(1)), (m.group(2).split('.')[1] if m.group(2) else None)
        # «34.3 i 4»: número suelto menor que el artículo anterior, que llevaba apartado → otro apartado de ese artículo
        if prev and prev[1] and not m.group(2) and art.isdigit() and prev[0].split()[0].isdigit() and int(art) < int(prev[0].split()[0]):
            art, apt = prev[0], art
        out.append((art, apt))
        prev = (art, apt)
    return out

TIT_MODIFICA = re.compile(r'\b(?:Modificaci[óo]|Addici[óo]|Supressi[óo]|Derogaci[óo])\s+(?:de|del|d[’\'])', re.I)
# la norma citada va nombrada antes: «el Codi de la circulació als articles 187.3 i 189.2», «la Llei … en els articles 72 i 194»
PRE_NORMA = re.compile(r'\b(?:Llei|Codi|Reglament|Directiva|Decret|Constituci[óo]|Conveni)\b(?P<x>[^.;:()]{0,70}?)(?:,\s*)?\b(?:en\s+els|als|a\s+l[’\']|en\s+l[’\']|en\s+el\s+seu|al\s+seu|en\s+els\s+seus)\s*$')
UE = re.compile(r'\(UE\)|\(CE\)|Diari\s+Oficial\s+de\s+la\s+Uni[óo]\s+Europea')
# otra norma nombrada en el mismo párrafo: «la Llei 21/2018», «la Llei de la seguretat social», «del Codi de la circulació»
NOMBRA = re.compile(r'\b(?:Llei|Decret|Reglament)\s+(?:\(?UE\)?\s*)?(?:n[úu]m\.\s*)?\d+/\d{2,4}|\b[Ll]lei\s+(?:qualificada\s+|general\s+|org[àa]nica\s+)?(?:de|del|d[’\'])\s*(?!\d)|\bCodi\s+(?:de|del|d[’\']|penal|civil)|'
                    r'\bReglament\s+(?:de|del|d[’\']|regulador)|\b(?:Conveni|Tractat|Directiva|Constituci[óo])\b|\b(?:Llei|llei)\s+(?:esmentada|mencionada|de\s+l[’\']impost)|\b(?:esmentada|indicada|mateixa)\s+[Ll]lei|\b(?:de|per)\s+la\s+Llei\b(?!\s+(?:present|aquesta))')
# «la disposició final tercera, que modifica els articles 6, 8 i 14 […] de la Llei qualificada de la Justícia»: la frase
# enumera lo que otra disposición cambia en otra norma, que puede nombrarse muy lejos
DESCRIBE = re.compile(r'\bque\s+(?:modifi|derog|afeg|suprim|renumer|introdu)', re.I)

def ambito(p, ini, fin, propios):
    pre, post = p[max(0, ini - 25):ini], p[fin:fin + 160]
    frase = re.split(r';|\.\s', p[:ini])[-1]
    if DESCRIBE.search(frase): return 'externa_o_ambigua'
    post = re.sub(r'^(?:\)?\.(?:\d+|[A-Za-z])\)?)+', '', post)
    post = re.sub(r'^(?:/\d+|\(\d+\)|[a-z]\))+', '', post)
    post = re.sub(r'^(?:\s*,?\s*(?:n[úu]m\.\s*\d+|(?:par[àa]grafs?|lletr(?:a|es)|incisos?|frase)\s+[\wàèéíòóúç]+\)?))+\s*,?', '', post)
    m = PRE_NORMA.search(p[max(0, ini - 110):ini])
    if m and not re.search(rf'{PROPIA}\s*$', p[max(0, ini - 110):ini][:m.start()]) and not re.search(r'\b(?:article|apartat)', m.group('x')): return 'externa_o_ambigua'
    post = re.sub(r'^\s*,?\s*(?:lletr(?:a|es)\s+[a-z]\)(?:\s*(?:,|i)\s*[a-z]\))*|apartats?\s+\d+(?:\s*(?:,|i)\s*\d+)*)\s*,?', '', post)
    for n in propios:                      # la norma se cita a sí misma por su nombre: «de la Constitució»
        if re.match(rf'^\s*,?\s*{DE}\s*{re.escape(n)}\b(?!\s+(?:de|del|d[’\'])\b)', post, re.I): return 'interna_explicita'
    if INTERNA.match(post): return 'interna_explicita'
    if re.match(r'\s+esmentats?\b|\s*,?\s+(?:la|el)\s+(?:Llei|Reglament|Codi|Decret)\b', post): return 'externa_o_ambigua'   # «l'article 46 esmentat», «l'article 63 la Llei 6/2014»
    if re.search(r'\b(?:Llei|Codi|Reglament|[A-Z]{3,})\s*,?\s*$', p[max(0, ini - 20):ini]): return 'externa_o_ambigua'             # «(LNAA, art. 55)»
    if re.match(r'\s*[“"«]', p): return 'externa_o_ambigua'                                                                       # texto entrecomillado de otra norma
    if EXTERNA.match(post) or PRE_AMBIG.search(pre): return 'externa_o_ambigua'
    if OTRA_NORMA.match(post) and not re.search(rf'\b(?:de|del|d[’\'])\s*{PROPIA}', post[:90], re.I): return 'externa_o_ambigua'
    return 'interna_implicita'

def tipo_norma(titulo):
    t = titulo.lower()
    if t.startswith('constituci'): return 'constitucio'
    if re.match(r'(reglament|decret(?!\s+legislatiu))', t): return 'reglament'
    return 'llei'

CUERPO = re.compile(r'(?:Reglament|Estatuts?|Instrucci[óo]\s+t[èe]cnica|Decret|Edicte|Classificaci[óo]|Pressupost|Quadre|Taules|Norma\s+t[èe]cnica)\b', re.I)
ANEXA = re.compile(r'Disposici\w+\s+\S+(?:\s+\S+)?\s+(?:de\s+la|del)\s+((?:Llei|Decret|Reglament)(?:\s+\d+/\d{4}|,\s+de(?:l|\s+l[’\'])\s*\d+[^,]*))')

def preceptos(unidades):
    """Unidades del HTML → preceptos {tit, paras, notas, cuerpo, anexa}.

    * Cuerpo: un documento del portal puede llevar varios textos con numeración propia (el decreto que aprueba, el
      reglamento, sus instrucciones técnicas, unos estatutos). Empieza uno nuevo en cada encabezado de nivel ≤ 3 que
      nombra un texto (CUERPO). Los anexos son cuerpos que no se analizan.
    * El portal añade al final las disposiciones de las leyes modificadoras bajo un encabezado propio
      («Disposicions transitòries de la Llei 18/2014, …»): se marcan con `anexa`.
    * En muchos textos el título del artículo va en un encabezado inferior («Article 1» en h5 y «Objecte» en h6, con el
      texto debajo del segundo), y las disposiciones van agrupadas («Disposicions finals» en h4 y «Primera» en h5)."""
    out, cuerpo, ncuerpos, cuerpos = [], 0, 1, [dict(tit='', anexo=False)]
    anexo, anexa, cur, grupo = None, '', None, None      # anexo = (nivel, cuerpo al que volver)
    for i, u in enumerate(unidades):
        niv, tit = u['nivel'], u['tit']
        if re.match(r'Annex', tit, re.I) and niv <= 4 and not (anexo and niv > anexo[0]):
            vuelve = anexo[1] if anexo else cuerpo
            cuerpos.append(dict(tit=tit, anexo=True)); cuerpo = len(cuerpos) - 1
            anexo, cur, grupo = (niv, vuelve), None, None
            continue
        if i > 0 and niv <= 3 and CUERPO.match(tit) and not es_precepto(tit):
            cuerpos.append(dict(tit=tit, anexo=False)); cuerpo = len(cuerpos) - 1
            anexo, cur, grupo, anexa = None, None, None, ''
            continue
        if anexo and niv <= anexo[0]:       # el anexo termina: se vuelve al cuerpo anterior
            cuerpo, anexo = anexo[1], None
        if anexo: continue
        m = ANEXA.match(tit)
        if niv <= 2: anexa = m.group(1) if m else ''
        if es_precepto(tit):
            if re.match(r'Disposicions\b', tit, re.I) and not u['paras']:
                grupo, cur = (tit, niv), None
                continue
            if grupo and niv <= grupo[1]: grupo = None
            cur = dict(tit=tit, nivel=niv, paras=list(u['paras']), notas=list(u['notas']), cuerpo=cuerpo, anexa=anexa)
            out.append(cur)
        elif cur and niv > cur['nivel']:
            cur['paras'] += u['paras']; cur['notas'] += u['notas']
            if 'rubrica' not in cur: cur['rubrica'] = tit
        elif grupo and niv > grupo[1]:
            cur = dict(tit=f'{grupo[0]}. {tit}', nivel=niv, paras=list(u['paras']), notas=list(u['notas']), cuerpo=cuerpo, anexa=anexa)
            out.append(cur)
        else:
            cur = None
            if grupo and niv <= grupo[1]: grupo = None
    titulos = {(x['cuerpo'], clave_titulo(x['tit'])) for x in out}
    fin = []
    for x in out:
        fin.append(x)
        k = clave_titulo(x['tit'])
        if not (k and k.isdigit()) or x['anexa']: continue
        for j, p in enumerate(x['paras']):
            m = re.match(r'Article\s+(\d+)\.\s', p)
            k2 = clave_titulo(fin[-1]['tit'])
            if m and int(m.group(1)) == int(k2) + 1 and (x['cuerpo'], m.group(1)) not in titulos:
                resto = fin[-1]['paras'][fin[-1]['paras'].index(p) + 1:]
                del fin[-1]['paras'][fin[-1]['paras'].index(p):]
                fin.append(dict(tit=p[:120], nivel=x['nivel'], paras=resto, notas=[], cuerpo=x['cuerpo'], anexa='', perdido=True))
                titulos.add((x['cuerpo'], m.group(1)))
    return fin, cuerpos

def analizar(nid, pag, titulo='', propios=()):
    tipo = tipo_norma(titulo)
    def ajena(post):   # «d'aquesta Llei» en un reglamento, «d'aquest Reglament» en una ley: habla de otra norma
        if tipo == 'reglament' and re.match(r'\W*(?:de\s+|d[’\']\s?)(?:aquesta|la\s+present)\s+llei\b', post, re.I): return True
        if tipo != 'reglament' and re.match(r'\W*(?:de\s+|del\s+|d[’\']\s?)(?:aquest|el\s+present|present)\s+(?:reglament|decret)\b', post, re.I): return True
        return False
    precs, cuerpos = preceptos(cargar(pag))
    est = [collections.defaultdict(list) for _ in cuerpos]      # por cuerpo: clave → [artículo, …]
    cuerpo, excluidos = [], 0
    for u in precs:
        if u['anexa']:      # no son preceptos de esta norma: no cuentan como destino, y «aquesta Llei» es la modificadora
            for p in u['paras']: cuerpo.append((f"{u['tit']} [de la {u['anexa']}]", p, True, u['cuerpo'], 0))
            continue
        todo = ' '.join(u['paras'])
        k = clave_titulo(u['tit'])
        vac = {m.group(1) for p in u['paras'] for m in [APT_VACIO.match(p)] if m}
        if k:
            est[u['cuerpo']][k].append(dict(tit=u['tit'], notas=u['notas'],
                                 apartados={a for p in u['paras'] for a in re.findall(r'^\s*(\d+)(?:\.(?:\s|$|[A-Za-zÀ-ú])|\s+[A-ZÀ-Ú])', p)} - vac,
                                 apartados_vacios=vac,
                                 sin_contenido=(not todo.strip()) or bool(SIN_CONTENIDO.match(todo)) or bool(re.search(r'\((?:Derogat|Suprimit|Sense contingut)\)\s*$', u['tit'], re.I))))
        if re.match(r'Disposici\w+\s+derogat[òo]ri', u['tit'], re.I) or MODIFICA.search(todo[:600]) or TIT_MODIFICA.search(u['tit']):
            excluidos += 1
            continue
        nue = len(UE.findall(todo))
        for p in u['paras']: cuerpo.append((u['tit'], p, False, u['cuerpo'], nue))
    cuerpos_con_art = [j for j, e in enumerate(est) if e]
    toc_linea = re.compile(rf'^\s*Article\s+\d+(?:{SUFS})?\.\s')
    res = []
    for tit, p, de_otra, nc, nue in cuerpo:
        todas = est[nc]
        if not todas and re.match(r'Article\s+[úu]nic\b', tit, re.I) and toc_linea.match(p):
            continue      # índex imprès dins l'Article únic d'un decret d'aprovació, no és una remissió
        destino_nc = nc if todas else (cuerpos_con_art[0] if len(cuerpos_con_art) == 1 else nc)
        todas_dest = est[destino_nc]
        cits, ocupado = [], []
        for rx in (APT, ART_APT):
            for m in rx.finditer(p):
                amb = ambito(p, m.start(), m.end(), propios)
                if amb == 'interna_explicita' and ajena(p[m.end():m.end() + 40]): amb = 'externa_o_ambigua'
                for a in re.findall(r'\d+', m.group('apts')): cits.append((m, norm_art(m.group('art')), a, amb))
                ocupado.append((m.start(), m.end()))
        for m in CIT.finditer(p):
            if any(a <= m.start() < b for a, b in ocupado): continue      # ya leída como «article N, apartat M»
            dentro = [(a, b) for a, b in ocupado if a < m.end() <= b]     # «apartat 2 de l'article 62»: el artículo ya está contado
            if dentro and len(items(m.group('lst'))) == 1: continue
            amb = ambito(p, m.start(), m.end(), propios)
            if amb == 'interna_explicita' and ajena(p[m.end():m.end() + 40]): amb = 'externa_o_ambigua'
            for art, apt in items(m.group('lst')): cits.append((m, art, apt, amb))
        cits.sort(key=lambda c: c[0].start())
        if nue >= 2 or re.match(r'\W*Art\.\s*\d', p):      # precepto que enumera artículos de actos de la UE
            cits = [(m, art, apt, 'externa_o_ambigua' if amb == 'interna_implicita' else amb) for m, art, apt, amb in cits]
        if de_otra: cits = [(m, art, apt, 'externa_o_ambigua' if amb == 'interna_explicita' else amb) for m, art, apt, amb in cits]
        for m, art, apt, amb in cits:
            r = dict(norma=nid, cuerpo=destino_nc, desde=tit, cita=m.group(0), art=art, apt=apt or '', ambito=amb,
                     contexto=p[max(0, m.start() - 160):m.end() + 160].replace('\n', ' '))
            dest = todas_dest.get(art)
            if amb == 'externa_o_ambigua': r['estado'] = 'no_comprobada'
            elif not todas_dest: r['estado'] = 'cuerpo_sin_articulos'
            elif not dest and any(art in e for j, e in enumerate(est) if j != destino_nc):
                r['estado'], r['ambito'] = 'no_comprobada', 'otro_cuerpo'      # existe en otro texto del mismo documento
            elif not dest and amb == 'interna_implicita' and NOMBRA.search(re.sub(rf'{PROPIA}\s+(?:Llei|Reglament|Decret|Codi)', '', p)):
                r['estado'], r['ambito'] = 'no_comprobada', 'externa_por_contexto'  # no existe aquí y el párrafo nombra otra norma
            elif not dest: r['estado'] = 'ARTICULO_NO_EXISTE'
            elif all(d['sin_contenido'] for d in dest): r['estado'] = 'ARTICULO_SIN_CONTENIDO'
            elif apt and len(dest) == 1 and dest[0]['apartados'] and apt not in dest[0]['apartados']: r['estado'] = 'APARTADO_NO_EXISTE'
            else: r['estado'] = 'ok'
            res.append(r)
    nart = sum(len(v) for e in est for v in e.values())
    return res, dict(articulos=nart, preceptos_excluidos=excluidos, estructura=est, cuerpos=cuerpos,
                     repetidos=sorted(f'{j}:{k}' if j else k for j, e in enumerate(est) for k, v in e.items() if len(v) > 1))

def cargar_lista(raiz):
    return json.load(open(os.path.join(raiz, 'data', os.environ.get('LISTA', 'vigente.json'))))

if __name__ == '__main__':
    raiz = sys.argv[1]
    lista = {n['id']: n for n in cargar_lista(raiz)}
    ids = sys.argv[2:] or list(lista)
    campos = ['norma', 'titulo_norma', 'cuerpo', 'desde', 'cita', 'art', 'apt', 'estado', 'ambito', 'contexto']
    os.makedirs(os.path.join(raiz, 'results'), exist_ok=True)
    ft = open(os.path.join(raiz, 'results', 'citas.csv'), 'w', newline='', encoding='utf-8')
    ff = open(os.path.join(raiz, 'results', 'candidatos.csv'), 'w', newline='', encoding='utf-8')
    wt, wf = csv.DictWriter(ft, campos, extrasaction='ignore'), csv.DictWriter(ff, campos, extrasaction='ignore')
    wt.writeheader(); wf.writeheader()
    tot, por_norma = collections.Counter(), {}
    faltan = []
    for nid in ids:
        if not os.path.exists(os.path.join(raiz, 'data', 'html', nid + '.html.gz')):
            faltan.append(nid); continue
        pag = gzip.open(os.path.join(raiz, 'data', 'html', nid + '.html.gz'), 'rt', encoding='utf-8', errors='replace').read()
        n = lista.get(nid, {})
        res, meta = analizar(nid, pag, n.get('titulo', ''), n.get('propios', ()))
        c = collections.Counter(f"{r['ambito']}|{r['estado']}" for r in res)
        por_norma[nid] = dict(articulos=meta['articulos'], cuerpos=sum(1 for c in meta['cuerpos'] if not c['anexo']), preceptos_excluidos=meta['preceptos_excluidos'],
                              numeros_repetidos=meta['repetidos'], citas=len(res), **dict(sorted(c.items())))
        tot['normas'] += 1; tot['articulos'] += meta['articulos']; tot['citas'] += len(res); tot.update(c)
        for r in res:
            r['titulo_norma'] = n.get('titulo', '')
            wt.writerow(r)
            if r['estado'] not in ('ok', 'no_comprobada', 'cuerpo_sin_articulos'): wf.writerow(r)
    tot['normas_sin_descargar'] = len(faltan)
    json.dump(dict(total=dict(sorted(tot.items())), por_norma=por_norma), open(os.path.join(raiz, 'results', 'counts.json'), 'w'),
              indent=1, ensure_ascii=False)
    print(json.dumps(dict(sorted(tot.items())), indent=1, ensure_ascii=False))
