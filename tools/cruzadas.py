"""Comprobación de remisiones entre normas (cruzadas) en Lean 4.

Lee las citas marcadas como `no_comprobada` en `results/citas.csv`, vincula deterministamente cada
cita a su norma de destino (por número de ley, alias del catálogo, título verificado, ley madre de
un reglamento o evidencia de párrafo sellada en `data/evidencia_parrafos.json.gz`), carga la
estructura de artículos de cada norma de destino desde `lean/AdLaw/Normas/*.lean` (y los suplementos
de estructura derivada en `data/suplementos_cruzadas.json`) y genera:

  - `results/cruzadas.csv`: todas las citas `no_comprobada` con su vinculación y resultado;
  - `results/cruzadas.json`: resumen de cobertura, capas de vinculación y residuales;
  - `lean/AdLaw/Cruzadas.lean`: teoremas `bienFormada «ID» = true ∧ fallos «ID» = [...]` por
    norma de destino, demostrados con `decide +kernel` reutilizando `AdLaw.Nucleo`.

No necesita los HTML descargados del Portal y solo usa la biblioteca estándar de Python.
Uso: python3 -I tools/cruzadas.py RAIZ
"""
from __future__ import annotations

from collections import Counter, defaultdict
import csv
from dataclasses import dataclass
import gzip
import hashlib
import json
import os
from pathlib import Path
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import a_lean

TAX = 'L2014021'
STRUCTURE_RE = re.compile(r'def «([^»]+)» : Norma where\n  articulos := \[(.*?)\]\n  citas :=', re.S)
ARTICLE_RE = re.compile(r'⟨(\d+), \[([^\]]*)\], (true|false), (true|false)⟩')

_PARA_CACHE: dict[str, dict] = {}


def _load_para_evidence(raiz: Path) -> dict[str, dict]:
    path = raiz / 'data' / 'evidencia_parrafos.json.gz'
    if not path.is_file():
        return {}
    data = json.loads(gzip.decompress(path.read_bytes()).decode('utf-8'))
    return data.get('bindings', {})


def _para_key(source: str, context: str, span: str) -> str:
    return f"{source}|{span}|{hashlib.sha256(context.encode('utf-8')).hexdigest()[:16]}"


def _para_lookup(source: str, context: str, span: str) -> dict | None:
    return _PARA_CACHE.get(_para_key(source, context, span))


ALIASES: dict[str, str] = {
    'L2024018': 'L2024018_E1',
}

# Complete triage of all 40 baseline outside-snapshot IDs (115 baseline rows) plus
# the 2 additional repealed/superseded IDs bound by extended numbered rules.
OUTSIDE_SNAPSHOT_TRIAGE: dict[str, dict[str, str]] = {
    # 1 snapshot-alias (11 baseline rows -> resolved via ALIASES to L2024018_E1)
    'L2024018': {
        'category': 'snapshot-alias',
        'origin': 'baseline',
        'resolved_to': 'L2024018_E1',
        'note': 'Llei 18/2024, de caça; present in snapshot under Portal alias L2024018_E1',
    },
    # 23 baseline repealed-or-superseded IDs (81 baseline rows)
    'L2004005': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 5/2004, del Codi de Duana; superseded by L2025010',
    },
    'L2014043': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 43/2014; repealed/superseded prior to snapshot',
    },
    'L2003015': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 15/2003, qualificada de protecció de dades personals; superseded by L2021029',
    },
    'L2004015': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 15/2004, qualificada d’incapacitació i organismes tutelars; superseded by L2022030',
    },
    'L2015001': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 1/2015, per a l’erradicació de la violència de gènere i domèstica; superseded by L2022006',
    },
    'L2014009': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 9/2014, d’ajuts a l’estudi; superseded by L2021010 (snapshot fiche L2021010_F)',
    },
    'L2016013': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 13/2016, de caça; superseded by L2024018_E1',
    },
    'L2005009': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 9/2005, qualificada del Codi penal; superseded by L2026018',
    },
    'L2008033': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 33/2008, qualificada de llibertat sindical; superseded by L2018032',
    },
    'L2010096': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 96/2010, de l’impost sobre la renda de les activitats econòmiques; repealed by L2014005',
    },
    'L2017011': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 11/2017; repealed/superseded prior to snapshot',
    },
    'L2014037': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 37/2014, de regulació dels jocs d’atzar; superseded by L2021004 / L2024014',
    },
    'L2015008': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 8/2015, de reestructuració i resolució d’entitats bancàries; superseded by L2021007',
    },
    'L2016009': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 9/2016, de creació d’AQUA; superseded by L2022011 / L2021023',
    },
    'L2018013': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 13/2018, del Tribunal d’Arbitratge; superseded/not in vigente snapshot',
    },
    'L2003008': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 8/2003, sobre el contracte de treball; superseded by L2008035 / L2018031',
    },
    'L2005004': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 4/2005, qualificada de les unions estables de parella; superseded by L2022030',
    },
    'L2008011': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 11/2008, de fundacions; superseded by L2023017',
    },
    'L2009003': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 3/2009; repealed/superseded prior to snapshot',
    },
    'L2014019': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 19/2014, qualificada de partits polítics; superseded by L2022043',
    },
    'L2018027': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 27/2018, amending Llei 8/2018 (absorbed into consolidated L2018008)',
    },
    'L2018030': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 30/2018, qualificada de seguretat pública; superseded by L2021031',
    },
    'L2021004': {
        'category': 'repealed-or-superseded',
        'origin': 'baseline',
        'note': 'Llei 4/2021, de text consolidat dels jocs d’atzar; superseded by L2024014',
    },
    # 8 baseline expired-budget-or-temporary IDs (2 resolved via HISTORICAL_SUPPLEMENTS)
    'L2022004': {
        'category': 'expired-budget-or-temporary',
        'origin': 'baseline',
        'resolved_to': 'historical-supplement',
        'note': 'Llei 4/2022, del pressupost 2022 (expired annual budget law); resolved via historical Portal supplement (L2020015 numbered + R20220309B title)',
    },
    'L2019023': {
        'category': 'expired-budget-or-temporary',
        'origin': 'baseline',
        'note': 'Llei 23/2019, de mesures urgents en matèria d’arrendaments d’habitatge (temporary)',
    },
    'L2020005': {
        'category': 'expired-budget-or-temporary',
        'origin': 'baseline',
        'note': 'Llei 5/2020, de mesures excepcionals COVID-19 (expired temporary law)',
    },
    'L2006004': {
        'category': 'expired-budget-or-temporary',
        'origin': 'baseline',
        'note': 'Llei 4/2006, de mesures urgents i puntuals de reforma de seguretat social (temporary)',
    },
    'L2018001': {
        'category': 'expired-budget-or-temporary',
        'origin': 'baseline',
        'note': 'Llei 1/2018, del pressupost per a l’exercici del 2018 (expired budget law)',
    },
    'L2019018': {
        'category': 'expired-budget-or-temporary',
        'origin': 'baseline',
        'resolved_to': 'historical-supplement',
        'note': 'Llei 18/2019, del pressupost per a l’exercici del 2019 (expired annual budget law); resolved via historical Portal supplement (L2025004 numbered + L2008017 title)',
    },
    'L2020016': {
        'category': 'expired-budget-or-temporary',
        'origin': 'baseline',
        'note': 'Llei 16/2020, de mesures excepcionals COVID-19 (expired temporary law)',
    },
    'L2022017': {
        'category': 'expired-budget-or-temporary',
        'origin': 'baseline',
        'note': 'Llei 17/2022, de mesures per millorar el poder adquisitiu (expired; Portal swapped text under L2020015)',
    },
    # 6 baseline drafting-typo-candidate IDs (7 baseline rows)
    'L2012043': {
        'category': 'drafting-typo-candidate',
        'origin': 'baseline',
        'note': 'Cited as Llei 43/2012 in R20170607C (likely Llei 43/2014)',
    },
    'L2009009': {
        'category': 'drafting-typo-candidate',
        'origin': 'baseline',
        'note': 'Cited as Llei 9/2009 del patrimoni cultural in R20101215B (likely Llei 9/2003, L2003009)',
    },
    'L2018010': {
        'category': 'drafting-typo-candidate',
        'origin': 'baseline',
        'note': 'Cited as Llei 10/2018, del 12 de juny, d’OIC in R20190306B (likely Llei 10/2008, L2008010)',
    },
    'L2021017': {
        'category': 'drafting-typo-candidate',
        'origin': 'baseline',
        'note': 'Cited as Llei 17/2021, del 17 de juny, COVID in R20211209A (no Llei 17/2021 of that date)',
    },
    'L2014016': {
        'category': 'drafting-typo-candidate',
        'origin': 'baseline',
        'note': 'Cited as Llei 16/2014 in R20221207J (likely Llei 6/2014 de serveis socials, L2014006)',
    },
    'L2020044': {
        'category': 'drafting-typo-candidate',
        'origin': 'baseline',
        'note': 'Cited as Llei 44/2020 in R20231030A (no Llei 44/2020 in Portal catalog)',
    },
    # 2 baseline active-omitted-candidate IDs (4 baseline rows -> resolved via SUPPLEMENTS)
    'L2022031': {
        'category': 'active-omitted-candidate',
        'origin': 'baseline',
        'resolved_to': 'supplement',
        'note': 'Llei 31/2022, del 21 de juliol, sectors ramader i agrícola; resolved via Portal supplement',
    },
    'L2003010': {
        'category': 'active-omitted-candidate',
        'origin': 'baseline',
        'resolved_to': 'supplement',
        'note': 'Llei 10/2003, del 27 de juny, de les finances comunals; resolved via Portal supplement',
    },
    # 2 newly bound outside-snapshot IDs (4 extended rows; both repealed/superseded)
    'L2008035': {
        'category': 'repealed-or-superseded',
        'origin': 'extended',
        'note': 'Llei 35/2008, del Codi de relacions laborals; superseded by L2018031',
    },
    'L2007004': {
        'category': 'repealed-or-superseded',
        'origin': 'extended',
        'note': 'Llei 4/2007, qualificada penitenciària; superseded by L2023019',
    },
}

# Baseline 14 titles from audit.py (matched with longest-prefix + word-boundary).
EXISTING_TITLES: dict[str, str] = {
    'de la constitució': 'CONSTITUCIO',
    'de la constitució del principat d’andorra': 'CONSTITUCIO',
    'de la llei general d’ordenació del territori i urbanisme': 'L20001229C',
    'de la llei de contractació pública': 'L2022014',
    'de la llei dels serveis de pagament i el diner electrònic': 'L2018008',
    'de la llei de l’impost sobre societats': 'L2010095',
    'de la llei de l’impost sobre la renda de les persones físiques': 'L2014005',
    'de la llei de l’impost general indirecte': 'L2012011',
    'de la llei de bases de l’ordenament tributari': TAX,
    'de la llei de la seguretat social': 'L2008017',
    'de la llei de serveis socials i sociosanitaris': 'L2014006',
    'del codi de la circulació': 'L2021012',
    'del codi de procediment civil': 'L2021022',
    'del codi de l’administració': 'L2023014',
}

# Unambiguous single-version titles verified directly against upstream/data/vigente.json.
TITLE_CLEAN: dict[str, str] = {
    'de la llei qualificada de la justícia': 'L19930903G',
    'de la llei d’ordenació i supervisió d’assegurances i reassegurances del principat d’andorra': 'L2017012',
    'de la llei d’ordenació i supervisió d’assegurances i reassegurances': 'L2017012',
    'de la llei general de les finances públiques': 'L19961219E',
    'de la llei de solvència, liquiditat i supervisió prudencial d’entitats bancàries i empreses d’inversió': 'L2018035',
    'de la llei sobre organització i funcionament de les entitats operatives del sistema financer': 'L2024007',
    'de la llei de l’impost sobre transmissions patrimonials immobiliàries': 'L20001229B',
    'de la llei nis-ad': 'L2022022',
    'de la llei de mesures per a la seguretat de les xarxes i dels sistemes d’informació': 'L2022022',
    'de la llei de societats anònimes i de responsabilitat limitada': 'L2007020',
    'de la llei de serveis de confiança electrònica': 'L2014035',
    'de la llei d’ocupació': 'L2019004',
    'de la llei de seguretat privada': 'L2022008',
    'de la llei qualificada de modificació del codi de procediment penal': 'L19981210H',
    'del codi de procediment penal': 'L19981210H',
    'de la llei general de l’allotjament turístic': 'L2017016',
    'de la llei de la cambra de comerç, indústria i serveis d’andorra': 'L19930903C',
    'de la llei de creació de la cambra de comerç, indústria i serveis d’andorra': 'L19930903C',
    'de la llei de garantia dels drets de les persones amb discapacitat': 'L20021017B',
    'de la llei de seguretat i qualitat industrial': 'L20000622F',
    'de la llei de regulació del règim disciplinari del sistema financer': 'L19971127A',
    'de la llei general de sanitat': 'L19890320B',
    'de la llei de mediació': 'L2018003',
    'de la llei de l’economia digital, l’emprenedoria i innovació': 'L2022042',
    'de la llei d’ordenació del territori i urbanisme': 'L20001229C',
    'de la llei general d’ordenació del territori i de l’urbanisme': 'L20001229C',
    'de la llei reguladora de l’actuació de les companyies d’assegurances': 'L19890511A',
    'de la llei de l’impost sobre la renda dels no-residents fiscals': 'L2010094',
    'de la llei de la llengua pròpia i oficial': 'L2024006',
    'de la llei de guarderies infantils': 'L19950511A',
    'de la llei sobre drets d’autor i drets veïns': 'L19990610E',
    'de la llei de l’impost sobre la inversió estrangera immobiliària al principat d’andorra': 'L2024003',
    'de la llei d’accessibilitat universal': 'L2025024',
    'de la llei d’exercici de professions titulades i de col·legis i associacions professionals': 'L2008006',
    'de la llei qualificada d’educació': 'L19930903F',
    'de la llei d’instauració de la jurisdicció administrativa i fiscal': 'L19910907A',
    'de la llei del ministeri fiscal': 'L19961212G',
    'de la llei de l’embargament': 'L2014044',
    'de la llei del cos penitenciari': 'L2007003',
    'de la llei transitòria de procediments judicials': 'L19931221A',
    'de la llei del procediment contenciós administratiu': 'L2022009',
    'de la llei de l’estatut de l’artista': 'L2022046',
    'de la llei d’inversió estrangera al principat d’andorra': 'L2012010',
    'de la llei d’inversió estrangera': 'L2012010',
    'de la llei de prevenció i lluita contra el blanqueig de diners o valors i el finançament del terrorisme': 'L2017014',
    'de llei d’agricultura i ramaderia, del 22 de juny del 2000': 'L20000622A',
    'de la llei d’agricultura i ramaderia': 'L20000622A',
    # Verified in-snapshot title aliases (consolidated/annual texts present in vigente.json)
    'de la llei qualificada d’immigració': 'L2012009',
    'de la llei de pressupost per a l’exercici del 2026': 'L2026001',
    'de la llei del pressupost per a l’exercici del 2026': 'L2026001',
    'de la llei de pressupost per a l’exercici del 2025': 'L2025004',
    'de la llei del pressupost per a l’exercici del 2025': 'L2025004',
}

# Verified titles of repealed or expired Portal instruments indexed in HISTORICAL_SUPPLEMENTS.
TITLE_HISTORICAL: dict[str, str] = {
    'de la llei de la jurisdicció administrativa i fiscal del 15 de novembre de 1989': 'L19891115A',
    'de la llei qualificada del matrimoni, del 30 de juny de 1995': 'L19950630H',
    'de la llei qualificada del matrimoni': 'L19950630H',
    'de la llei de l’adopció i de les altres formes de protecció del menor desemparat': 'L19960321D',
    'de la llei de l’impost sobre les plusvàlues en les transmissions patrimonials immobiliàries': 'L2006021',
    'de la llei del pressupost per a l’exercici del 2019': 'L2019018',
    'de la llei de pressupost per a l’exercici del 2019': 'L2019018',
    'de la llei de pressupost per a l’exercici del 2022': 'L2022004',
    'de la llei del pressupost per a l’exercici del 2022': 'L2022004',
    'del decret de l’11 de maig del 2016 d’aprovació del reglament regulador dels requisits per obtenir el certificat d’aptitud': 'R20160511A',
    'del decret 316/2024': 'R20240821A',
}

# Unambiguous dated decrees, legislative decrees, and named regulations verified against vigente.json.
DECRET_OR_REGLAMENT: dict[str, str] = {
    'del decret de suspensió de pagaments i fallida, del 4 d’octubre de 1969': 'A19691004A',
    'del decret, del 4 d’octubre de 1969, en relació a la cessació de pagaments i fallides': 'A19691004A',
    'del decret legislatiu, del 20-5-2015, de publicació del text refós de la llei general de les finances públiques': 'L19961219E',
    'del decret legislatiu del 30-5-2018 de publicació del text refós de la llei 11/2016': 'L2016011',
    'del decret legislatiu del 30 de maig del 2018 de publicació del text refós de la llei 11/2016': 'L2016011',
    'del decret de 15 de febrer de 2012 pel qual s’aprova el reglament de formulació de comptes anuals consolidats': 'R20120215A',
    'del decret del 15 de febrer del 2012 pel qual s’aprova el reglament de formulació de comptes anuals consolidats': 'R20120215A',
    'del decret del 15-02-2012 pel qual es modifica el reglament de formulació dels comptes anuals consolidats': 'R20120215A',
    'del decret del 20 de juny del 2018 pel qual s’aprova el reglament de la llei 8/2018': 'R20180620D',
    'del decret del 28 de novembre del 2018 pel qual s’aprova el reglament relatiu al règim jurídic dels serveis de pagament': 'R20181121A',
    'del decret del 8 de juliol del 2020 pel qual s’aprova el reglament d’ordenació de les titulacions d’ensenyament superior estatals': 'R20200708D',
    'del decret del 12-2-2020 d’aprovació del reglament de l’ocupació': 'R20200212A',
    'del decret 255/2024 d’aprovació del reglament d’armes': 'R20240619B',
    'del decret pel qual s’aprova el reglament de desenvolupament de la llei 35/2018': 'R20190306B',
    'del reglament del servei crce': 'R20220504E',
    'del reglament de les llicències menors': 'R20250617A',
    'del reglament sobre la detecció de triquines en les carns fresques de porcs domèstics engreixats i salvatges': 'R20050928A',
    'del reglament del procediment per a la concessió i el control de les subvencions i les transferències': 'R20000712D',
    'del reglament de l’ocupació': 'R20200212A',
    'del reglament del procediment administratiu de la seguretat social': 'R20150527E',
    'del reglament regulador de la distribució competencial, la participació, la planificació, la inspecció i el finançament en l’àmbit dels serveis socials i sociosanitaris': 'R20170607A',
}

# Separate tier for titles whose modern snapshot consolidation/code replaced an older law
# of the same or near-identical name (kept distinct from deterministic clean bindings).
TITLE_PREDECESSOR_RISK: dict[str, str] = {
    'del codi penal': 'L2026018',
    'de la llei de la funció pública': 'L2019001',
    'del reglament del consell general': 'R20260604A',
    'de la llei del registre civil': 'L2026009',
    'de la llei de fundacions': 'L2023017',
    'de la llei qualificada d’associacions': 'L2023020',
    'de la llei d’arrendaments de finques urbanes': 'L2022015',
    'de la llei qualificada de partits polítics i finançament electoral': 'L2022043',
    'de la llei qualificada de partits polítics': 'L2022043',
    'de la llei del dipòsit legal': 'L2025015',
    'de la llei d’ajuts a l’estudi': 'L2021010',
    'de la llei qualificada de seguretat pública': 'L2021031',
    'de la llei de pesca i de gestió del medi aquàtic': 'L2021026',
    'de la llei de pesca i gestió del medi aquàtic': 'L2021026',
    'de la llei de caça': 'L2024018_E1',
    'de la llei reguladora de l’organització i funcionament de les entitats operatives del sistema financer': 'L2024007',
    'de la llei del codi de la circulació': 'L2021012',
    'de la llei qualificada de protecció de dades personals': 'L2021029',
    'de la llei qualificada del tribunal constitucional': 'L2023021',
    'de la llei de relacions laborals': 'L2018031',
    'del codi de relacions laborals': 'L2018031',
    'de la llei dels jocs d’atzar': 'L2024014',
    'de la llei d’accessibilitat': 'L2025024',
    'de la llei de la jurisdicció administrativa i fiscal': 'L19910907A',
    'del reglament d’aplicació de la llei 5/2014, del 24 d’abril, de l’impost sobre la renda de les persones físiques': 'R20231229D',
    'del reglament de les prestacions tècniques i tecnològiques': 'R20221207J',
    'del reglament de prestacions tècniques i tecnològiques': 'R20221207J',
    'del reglament regulador de les prestacions tècniques i tecnològiques': 'R20221207J',
}

# Implementing regulations whose own vigente.json title explicitly and unambiguously names
# a single parent law/code in vigente.json.
PARENT_REGULATIONS: dict[str, tuple[str, tuple[str, ...]]] = {
    'R20250903A': ('L2025010', ('del codi',)),
    'R20251210E': ('L2024014', ('de la llei',)),
    'R20250617A': ('L2024014', ('de la llei',)),
    'R20220302A': ('L2017014', ('de la llei',)),
    'R20140702A': ('L2012011', ('de la llei de l’impost', 'de la llei')),
    'R20250409A': ('L2012010', ('de la llei',)),
    'R20190306A': ('L2018036', ('de la llei',)),
    'R20231229B': ('L2010094', ('de la llei de l’impost', 'de la llei')),
    'R20231229D': ('L2014005', ('de la llei de l’impost', 'de la llei')),
    'R20231229C': ('L2010095', ('de la llei de l’impost', 'de la llei')),
    'R20260204A': ('L2022014', ('de la llei',)),
    'R20250416A': ('L2024003', ('de la llei de l’impost', 'de la llei')),
    'R20190514A': ('L20001229B', ('de la llei de l’impost', 'de la llei')),
    'R20221026A': ('L2013017', ('de la llei',)),
    'R20240327F': ('L2008017', ('de la llei',)),
    'R20240214B': ('L2022046', ('de la llei',)),
    'R20140416C': ('L2007020', ('de la llei',)),
    'R20190508C': ('L2017012', ('de la llei',)),
    'R20220629A': ('L2022019', ('de la llei de l’impost', 'de la llei')),
    'R20250226A': ('L2022008', ('de la llei',)),
    'R20220720A': ('L2021007', ('de la llei',)),
    'R20241030J': ('L2024007', ('de la llei',)),
    'R20170607A': ('L2014006', ('de la llei',)),
    'R20221207J': ('L2014006', ('de la llei',)),
    'R20150527B': ('L2008017', ('de la llei',)),
    'R20150527H': ('L2008017', ('de la llei',)),
    'R20150527E': ('L2008017', ('de la llei',)),
    'R20260610B': ('L2025030', ('de la llei',)),
}

# Refused multi-version titles (multiple competing live instruments in snapshot).
TITLE_AMBIGUOUS_VERSION: tuple[str, ...] = (
    'de la llei d’auditoria de comptes',
    'del reglament del dret a la defensa i l’assistència tècnica lletrades',
)

# Refused titles whose base instrument is absent from both snapshot and Portal supplements
# (checked before predecessor-risk): 1 repealed BOPA-only legislative decree (10 rows) +
# 3 BOPA-only active administrative decrees (7 rows).
TITLE_OUTSIDE_SNAPSHOT: tuple[str, ...] = (
    'del decret legislatiu del 12 de febrer del 2014',
    'del decret legislatiu del 12 del febrer del 2014',
    'del decret pel qual s’aprova el marc comptable',
    'del decret del 24-02-2016',
    'del decret 346/2021',
)

# Regulations whose annexes adopt EU technical standards (RTS/ITS) tables.
EU_RTS_REGULATIONS: frozenset[str] = frozenset({
    'R20190403B',
    'R20211103A',
    'R20240124A',
    'R20251008C',
    'R20260722C',
})

# Regexes for parsing citations and Lean structures.
NUMBER_DIRECT = re.compile(r'^de la llei (?:qualificada )?(\d{1,3})/(\d{4})(?![\w/])')
NUMBER_TEXT_REFOS = re.compile(r'^del text refós de la llei (?:qualificada )?(\d{1,3})/(\d{4})(?![\w/])')
NUMBER_EXTENDED = re.compile(r'^(?:de la|a la|en la|de) llei (?:qualificada )?(\d{1,3})/(\d{4})(?![\w/])')

_PEEL_PATTERNS: tuple[re.Pattern[str], ...] = (
    re.compile(r'^[\s,;)]+'),
    re.compile(r'^\.[a-z](?:\.[a-z0-9]+)?\b'),
    re.compile(r'^[a-z]\)(?:\s*i\s*[a-z]\))?'),
    re.compile(
        r'^lletr(?:a|es)\s+[a-z0-9()\s,i-]+?'
        r'(?=\s+(?:de\s+la|del|de\s+l’|a\s+la|en\s+la|al\s+|d’aquest|esmentat|citat|referit|susdit)|\s*[,;.]|$)'
    ),
    re.compile(
        r'^apartats?\s+[0-9a-z()\s,i.-]+?'
        r'(?=\s+(?:de\s+la|del|de\s+l’|a\s+la|en\s+la|al\s+|lletr|paràgraf|d’aquest|esmentat|citat)|\s*[,;.]|$)'
    ),
    re.compile(
        r'^paràgrafs?\s+[0-9a-z()\s,i.-]+?'
        r'(?=\s+(?:de\s+la|del|de\s+l’|a\s+la|en\s+la|al\s+|d’aquest|esmentat|citat)|\s*[,;.]|$)'
    ),
    re.compile(
        r'^números?\s+[0-9ivxlcdm()\s,i.-]+?'
        r'(?=\s+(?:de\s+la|del|de\s+l’|a\s+la|en\s+la|al\s+|d’aquest|esmentat|citat)|\s*[,;.]|$)'
    ),
    re.compile(
        r'^punts?\s+[0-9a-z()\s,i.-]+?'
        r'(?=\s+(?:de\s+la|del|de\s+l’|a\s+la|en\s+la|al\s+|d’aquest|esmentat|citat)|\s*[,;.]|$)'
    ),
    re.compile(r'^(?:i\s+següents|i\s+concordants|respectivament|ambdós\s+inclosos|ambdues\s+incloses)\b'),
)

_EXISTING_PREFIXES = tuple((k, re.compile(re.escape(k) + r'(?![\w’])'), v)
                           for k, v in sorted(EXISTING_TITLES.items(), key=lambda kv: len(kv[0]), reverse=True))
_CLEAN_PREFIXES = tuple((k, re.compile(re.escape(k) + r'(?![\w’])'), v)
                        for k, v in sorted(TITLE_CLEAN.items(), key=lambda kv: len(kv[0]), reverse=True))
_DECRET_PREFIXES = tuple((k, re.compile(re.escape(k) + r'(?![\w’])'), v)
                         for k, v in sorted(DECRET_OR_REGLAMENT.items(), key=lambda kv: len(kv[0]), reverse=True))
_HISTORICAL_PREFIXES = tuple((k, re.compile(re.escape(k) + r'(?![\w’])'), v)
                             for k, v in sorted(TITLE_HISTORICAL.items(), key=lambda kv: len(kv[0]), reverse=True))
_PREDECESSOR_PREFIXES = tuple((k, re.compile(re.escape(k) + r'(?![\w’])'), v)
                              for k, v in sorted(TITLE_PREDECESSOR_RISK.items(), key=lambda kv: len(kv[0]), reverse=True))
_AMBIGUOUS_PREFIXES = tuple(re.compile(re.escape(k) + r'(?![\w’])') for k in TITLE_AMBIGUOUS_VERSION)
_OUTSIDE_PREFIXES = tuple(re.compile(re.escape(k) + r'(?![\w’])') for k in TITLE_OUTSIDE_SNAPSHOT)

_TITLE_CONTINUATION = re.compile(
    r'^(?:qualificada|general|orgànica|transitòria|reguladora|d’|de |del |dels |sobre |per a |que regula|\d|nis-ad)'
)
_RE_EU_START = re.compile(
    r'^(?:del reglament(?: delegat| d’execució)?\s*\((?:ue|ce|cee)\)|de la directiva|'
    r'de la decisió\s*(?:\((?:ue|ce)\)|\d{4}/\d+\s+del\s+bce\b)|del tractat de funcionament|'
    r'del reglament ce\b|del reglament \(ue\))'
)
_RE_EU_ANY = re.compile(
    r'(?:reglament(?: delegat| d’execució)?\s*\((?:ue|ce|cee)\)|reglament ce\s+\d+/\d+|'
    r'directiva\s+\d{4}/\d+|diari oficial de la unió europea|reglaments? cepe/onu|'
    r'codi civil (?:espanyol|francès)|llei (?:espanyola|francesa))'
)
_RE_TREATY_START = re.compile(
    r'^(?:del conveni|de l’acord (?:comunitat europea|monetari|internacional|europeu|entre)|'
    r'de l’acord ce/|del model de conveni\b|del cdpd\b|de l’mcaa\b|'
    r'del tractat|del protocol|de la convenció|de l’annex [a-z] del conveni|[a-z] del tractat\b)'
)
_RE_TREATY_ANY = re.compile(
    r'\b(?:conveni d’istanbul|conveni relatiu|conveni europeu|acord monetari|acord comunitat europea)\b'
)
_RE_SELF_OR_STATUTES = re.compile(
    r'^(?:d’aquest(?:a|s|es)?\s+(?:llei|reglament|codi|decret|estatut|norm(?:a|es)|acord|annex|disposició)|'
    r'del present\s+(?:reglament|codi|decret|estatut|annex)|'
    r'de la present\s+(?:llei|disposició|norma)|dels? presents? estatuts?|dels? estatuts?)'
)
_RE_ANAPHORIC = re.compile(
    r'^(?:de la (?:mateixa|dita|referida|susdita|esmentada) llei|'
    r'de l’(?:esmentada|indicada|al·ludida|referida|citada) llei|'
    r'de la llei (?:esmentada|citada|referida|mencionada|susdita|en qüestió|vigent)|'
    r'del (?:mateix|dit|referit|susdit|esmentat) (?:reglament|codi|decret|article|apartat)|'
    r'del (?:reglament|codi|decret) (?:esmentat|citat|referit|vigent)|'
    r'esmentat|citat|referit|susdit|de la llei\b|del codi\b|del reglament\b|del decret\b)'
)
_RE_INTERNAL_DIV = re.compile(
    r'^(?:de la secció|del capítol|del títol|de l’annex|del llibre|del mateix article|'
    r'del present article|d’aquest article|d’aquest capítol|d’aquesta secció)'
)
_RE_COMPOUND = re.compile(
    r'^(?:i (?:els?|les?|l’|a l’|a les?|als?)\s*(?:articles?|apartats?|capítols?|disposici)|'
    r'(?:els?|les?|l’)\s*(?:articles?|apartats?)|el número|i concordants|i que afegeix|'
    r'així com (?:els?|l’|el previst)|o (?:de |a |amb )?(?:l’article|els articles|l’apartat))'
)

STRUCTURE = re.compile(r'^def «([^»]+)» : Norma where\n  articulos := (.*?)\n  citas := ', re.M | re.S)
ARTICLE = re.compile(r'⟨(\d+), \[([\d, ]*)\], (true|false), (true|false)⟩')

CSV_COLUMNS = [
    'line', 'source', 'source_status', 'body', 'provision', 'citation',
    'article', 'section', 'binding', 'tier', 'confidence',
    'span_disambiguated', 'predecessor_risk', 'residual_kind',
    'alias_from', 'target', 'target_status', 'result',
]


@dataclass(frozen=True)
class BindingResult:
    """Canonical result of binding a single cross-law citation row."""
    target: str
    binding: str
    tier: str
    confidence: str
    span_disambiguated: bool = False
    predecessor_risk: bool = False
    residual_kind: str = ''
    alias_from: str = ''


def locate_span(context: str, span: str) -> tuple[int | None, bool]:
    """Locate citation span inside context using corpus.py:242's 160-char window invariant.

    Returns (start_index, was_disambiguated). Never guesses when multiple occurrences
    remain indistinguishable.
    """
    if not span:
        return None, False
    if context.count(span) == 1:
        return context.find(span), False
    occurrences = [m.start() for m in re.finditer(re.escape(span), context)]
    if not occurrences:
        return None, False
    # Necessary geometric invariant of corpus.py:242: p[max(0, start - 160):end + 160].
    valid = [pos for pos in occurrences if pos <= 160 and (len(context) - pos - len(span)) <= 160]
    if len(valid) == 1:
        return valid[0], True
    if len(valid) > 1:
        wb = [
            pos for pos in valid
            if (pos == 0 or not context[pos - 1].isalnum())
            and (pos + len(span) == len(context) or not context[pos + len(span)].isalnum())
        ]
        if len(wb) == 1:
            return wb[0], True
        anchors = [
            pos for pos in valid
            if (len(context) > 160 and pos == 160) or (pos + len(span) == len(context) - 160)
        ]
        if len(anchors) == 1:
            return anchors[0], True
    return None, False


def peel_qualifiers(raw_suffix: str) -> tuple[str, bool]:
    """Conservatively peel intervening sub-provision qualifiers between span and instrument name."""
    norm = raw_suffix.lower().replace("'", '’')
    trimmed = norm.lstrip(' ,')
    s = norm
    changed = True
    while changed:
        changed = False
        for pat in _PEEL_PATTERNS:
            m = pat.match(s)
            if m and m.end() > 0:
                s = s[m.end():]
                changed = True
                break
    if s.startswith('de la de la '):
        s = s[6:]
    return s, s != trimmed


def _match_prefix(suffix: str, compiled: tuple[tuple[str, re.Pattern[str], str], ...]) -> str | None:
    for _, pat, target in compiled:
        if pat.match(suffix):
            return target
    return None


def _is_bare_parent_phrase(suffix: str, phrase: str) -> bool:
    m = re.match(re.escape(phrase) + r'(?![\w’])([\s,;:.()]*)(.*)', suffix)
    if not m:
        return False
    if phrase == 'de la llei de l’impost':
        return True
    sep, rest = m.group(1), m.group(2)
    if sep.strip() or not rest:
        return True
    return not bool(_TITLE_CONTINUATION.match(rest))


def _classify_residual(source: str, peeled: str) -> str:
    if any(p.match(peeled) for p in _AMBIGUOUS_PREFIXES):
        return 'title-ambiguous-version'
    if any(p.match(peeled) for p in _OUTSIDE_PREFIXES):
        return 'title-outside-snapshot'
    if _RE_EU_START.match(peeled) or source in EU_RTS_REGULATIONS or _RE_EU_ANY.search(peeled[:120]):
        return 'eu-or-foreign'
    if _RE_TREATY_START.match(peeled) or _RE_TREATY_ANY.search(peeled[:120]):
        return 'international-treaty'
    if _RE_SELF_OR_STATUTES.match(peeled):
        return 'contextual-self-or-statutes'
    if _RE_ANAPHORIC.match(peeled):
        return 'contextual-anaphoric'
    if _RE_INTERNAL_DIV.match(peeled):
        return 'contextual-internal-division'
    if _RE_COMPOUND.match(peeled):
        return 'compound-list-unresolved'
    return 'unanchored-unbound'


def _apply_alias(raw_target: str) -> tuple[str, str]:
    if raw_target in ALIASES:
        return ALIASES[raw_target], raw_target
    return raw_target, ''


def bind_row(
    source: str,
    context: str,
    span: str,
    *,
    use_paragraph_evidence: bool = True,
) -> BindingResult:
    """Bind a single cross-law citation using the deterministic layered pipeline."""
    pos, disambiguated = locate_span(context, span)
    if pos is None:
        return BindingResult(
            target='',
            binding='ambiguous-span',
            tier='residual',
            confidence='ambiguous',
            span_disambiguated=False,
            residual_kind='ambiguous-span',
        )

    raw_suffix = context[pos + len(span):]
    raw_norm = raw_suffix.lstrip(' ,').lower().replace("'", '’')
    peeled, _ = peel_qualifiers(raw_suffix)

    # Step C: Numbered law citations (direct, text refós, extended after peeling).
    m = NUMBER_DIRECT.match(raw_norm)
    if m and not disambiguated:
        raw_target = f'L{m[2]}{int(m[1]):03}'
        target, alias_from = _apply_alias(raw_target)
        return BindingResult(
            target=target,
            binding='number-alias' if alias_from else 'number',
            tier='deterministic',
            confidence='explicit-structural',
            span_disambiguated=False,
            alias_from=alias_from,
        )

    m = NUMBER_TEXT_REFOS.match(peeled)
    if m:
        raw_target = f'L{m[2]}{int(m[1]):03}'
        target, alias_from = _apply_alias(raw_target)
        return BindingResult(
            target=target,
            binding='numbered-text-refos',
            tier='deterministic',
            confidence='explicit-structural',
            span_disambiguated=disambiguated,
            alias_from=alias_from,
        )

    m = NUMBER_EXTENDED.match(peeled)
    if m:
        raw_target = f'L{m[2]}{int(m[1]):03}'
        target, alias_from = _apply_alias(raw_target)
        return BindingResult(
            target=target,
            binding='numbered-extended',
            tier='deterministic',
            confidence='explicit-structural',
            span_disambiguated=disambiguated,
            alias_from=alias_from,
        )

    # Refusal guard for explicitly dated repealed laws or ambiguous multi-version titles
    # before prefix title tables run.
    if any(p.match(peeled) for p in _AMBIGUOUS_PREFIXES):
        return BindingResult(
            target='',
            binding='unbound',
            tier='residual',
            confidence='unresolved',
            span_disambiguated=disambiguated,
            residual_kind='title-ambiguous-version',
        )
    if any(p.match(peeled) for p in _OUTSIDE_PREFIXES):
        return BindingResult(
            target='',
            binding='unbound',
            tier='residual',
            confidence='unresolved',
            span_disambiguated=disambiguated,
            residual_kind='title-outside-snapshot',
        )

    # Step D: Longest-prefix + word-boundary title matching.
    raw_head = re.split(r'[.,;:()!?»”]', raw_norm, maxsplit=1)[0].rstrip()
    if not disambiguated and raw_head in EXISTING_TITLES:
        return BindingResult(
            target=EXISTING_TITLES[raw_head],
            binding='title',
            tier='deterministic',
            confidence='title-verified',
            span_disambiguated=False,
        )

    target = _match_prefix(peeled, _EXISTING_PREFIXES)
    if target is not None:
        return BindingResult(
            target=target,
            binding='existing-title-prefix',
            tier='deterministic',
            confidence='title-verified',
            span_disambiguated=disambiguated,
        )

    target = _match_prefix(peeled, _CLEAN_PREFIXES)
    if target is not None:
        return BindingResult(
            target=target,
            binding='title-clean',
            tier='deterministic',
            confidence='title-verified',
            span_disambiguated=disambiguated,
        )

    target = _match_prefix(peeled, _DECRET_PREFIXES)
    if target is not None:
        return BindingResult(
            target=target,
            binding='decret-or-reglament',
            tier='deterministic',
            confidence='title-verified',
            span_disambiguated=disambiguated,
        )

    target = _match_prefix(peeled, _HISTORICAL_PREFIXES)
    if target is not None:
        return BindingResult(
            target=target,
            binding='title-historical',
            tier='deterministic',
            confidence='title-verified',
            span_disambiguated=disambiguated,
        )

    target = _match_prefix(peeled, _PREDECESSOR_PREFIXES)
    if target is not None:
        return BindingResult(
            target=target,
            binding='title-predecessor-risk',
            tier='title-predecessor-risk',
            confidence='predecessor-risk',
            span_disambiguated=disambiguated,
            predecessor_risk=True,
        )

    # Step E: Implementing regulation -> parent law bindings.
    if source in PARENT_REGULATIONS:
        parent_target, phrases = PARENT_REGULATIONS[source]
        if any(_is_bare_parent_phrase(peeled, phrase) for phrase in phrases):
            return BindingResult(
                target=parent_target,
                binding='parent-regulation',
                tier='parent-regulation',
                confidence='parent-regulation',
                span_disambiguated=disambiguated,
            )

    # Step G: Explicit residual classification, with sealed offline paragraph-context pass (Step F).
    residual_kind = _classify_residual(source, peeled)
    if use_paragraph_evidence and residual_kind in (
        'unanchored-unbound',
        'contextual-anaphoric',
        'compound-list-unresolved',
    ):
        para_hit = _para_lookup(source, context, span)
        if para_hit is not None:
            return BindingResult(
                target=para_hit['target'],
                binding=para_hit['binding'],
                tier=para_hit['tier'],
                confidence=para_hit['confidence'],
                span_disambiguated=disambiguated,
                predecessor_risk=bool(para_hit['predecessor_risk']),
                alias_from=para_hit.get('alias_from', ''),
            )
    return BindingResult(
        target='',
        binding='unbound',
        tier='residual',
        confidence='unresolved',
        span_disambiguated=disambiguated,
        residual_kind=residual_kind,
    )




def cargar_suplementos(raiz: Path) -> tuple[dict[str, dict], dict[str, dict]]:
    path = raiz / 'data' / 'suplementos_cruzadas.json'
    if not path.is_file():
        return {}, {}
    raw = json.loads(path.read_text(encoding='utf-8'))
    return raw.get('activos', {}), raw.get('historicos', {})


def cargar_catalogo(raiz: Path, activos: dict, historicos: dict) -> dict[str, str]:
    vig = json.loads((raiz / 'data' / 'vigente.json').read_text(encoding='utf-8'))
    cat = {r['id']: r['situacion'] for r in vig}
    for sid in activos:
        cat[sid] = 'supplement'
    for sid, meta in historicos.items():
        cat[sid] = meta.get('status', 'repealed')
    return cat


def cargar_cuerpos(raiz: Path, target: str, catalog: dict[str, str], activos: dict, historicos: dict):
    """Carga los cuerpos con artículos de `target` desde suplementos derivados o `lean/AdLaw/Normas/`."""
    supp = activos.get(target) or historicos.get(target)
    if supp is not None:
        arts = {}
        for k, (sections, empty) in supp['articles'].items():
            code = a_lean.codigo(k)
            if code is None:
                raise ValueError(f'clave no codificable en suplemento {target}:{k}')
            arts[code] = (tuple(sections), bool(empty), True)
        return {'': arts}

    if target not in catalog:
        return {}

    path = raiz / 'lean' / 'AdLaw' / 'Normas' / f'{a_lean.modulo(target)}.lean'
    if not path.is_file():
        return {}

    text = path.read_text(encoding='utf-8')
    bodies = {}
    for name, block in STRUCTURE_RE.findall(text):
        body_id = '' if name == target else name[len(target) + 2:]
        arts = {
            int(k): (tuple(map(int, nums.split(', '))) if nums else (), empty == 'true', unique == 'true')
            for k, nums, empty, unique in ARTICLE_RE.findall(block)
        }
        if not arts or len(arts) != block.count('⟨') or body_id in bodies:
            raise ValueError(f'estructura no analizable en {name}')
        bodies[body_id] = arts
    return bodies


def clasificar(bodies, key, section, *, in_catalog: bool, is_self: bool) -> str:
    if is_self:
        return 'self'
    if not in_catalog:
        return 'outside-snapshot'
    if key is None:
        return 'unsupported-key'
    if len(bodies) == 0:
        return 'zero-body'
    if len(bodies) > 1:
        return 'multi-body-unresolved'
    (articles,) = bodies.values()
    if key not in articles:
        return 'articuloNoExiste'
    sections, empty, unique = articles[key]
    if empty:
        return 'sinContenido'
    if section is None:
        return 'ok' if unique else 'duplicado'
    if not unique:
        return 'duplicado'
    if not sections:
        return 'sin_apartados'
    return 'ok' if section in sections else 'apartadoNoExiste'


def estado_nucleo(status: str) -> str:
    """Proyecta el estado detallado al tipo `AdLaw.Estado` de `AdLaw/Nucleo.lean`."""
    if status in ('articuloNoExiste', 'apartadoNoExiste', 'sinContenido'):
        return status
    return 'ok'


def escribir_lean(raiz: Path, groups: dict, structures: dict, titulos: dict[str, str]) -> tuple[int, int]:
    """Escribe `lean/AdLaw/Cruzadas.lean` reutilizando `AdLaw.Nucleo` (`bienFormada` y `fallos`)."""
    out = [
        'import AdLaw.Nucleo', '',
        "/-! Comprobación en Lean 4 de las remisiones entre normas del Portal Jurídic del Principat d'Andorra.",
        '    Reutiliza `AdLaw.Nucleo` (`bienFormada`, `fallos`) con `decide +kernel` por norma de destino.',
        '    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.',
        '    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/', '',
        'set_option maxRecDepth 200000',
        'set_option maxHeartbeats 0',
        'namespace AdLaw.Cruzadas',
        'open AdLaw', '',
    ]
    total_citas, total_fallos = 0, 0
    for target in sorted(groups):
        if not re.fullmatch(r'[A-Za-z0-9_]+', target):
            raise ValueError(f'identificador Lean no seguro: {target}')
        arts_map = structures[target]
        arts = [
            f"⟨{k}, {list(nums)}, {'true' if empty else 'false'}, {'true' if unique else 'false'}⟩"
            for k, (nums, empty, unique) in sorted(arts_map.items())
        ]
        # Ordenar citas por clave para cumplir `bienFormada` (noDecreciente)
        filas = sorted(groups[target], key=lambda x: (x[1], x[0]))
        cits = [
            f"⟨{linea}, {key}, {('some ' + str(sec)) if sec is not None else 'none'}, {'true' if tier == 'deterministic' else 'false'}⟩"
            for linea, key, sec, tier, _est in filas
        ]
        fallos = [(linea, est) for linea, _key, _sec, _tier, est in filas if est != 'ok']
        nom = f'«{target}»'
        tit = a_lean.lit(titulos.get(target, target))
        out += [
            f'/-- {tit}: {len(filas)} remisiones cruzadas comprobadas, {len(fallos)} no resuelven en `AdLaw.Nucleo`. -/',
            f'def {nom} : Norma where',
            f'  articulos := {a_lean.lista(arts)}',
            f'  citas := {a_lean.lista(cits)}', '',
            f"theorem {nom}.remisiones : bienFormada {nom} = true ∧ fallos {nom} = {a_lean.lista([f'⟨{l}, .{e}⟩' for l, e in fallos], '      ')} := by",
            '  decide +kernel', '',
        ]
        total_citas += len(filas)
        total_fallos += len(fallos)
    out.append('end AdLaw.Cruzadas')
    (raiz / 'lean' / 'AdLaw' / 'Cruzadas.lean').write_text('\n'.join(out) + '\n', encoding='utf-8')
    return total_citas, total_fallos


def ejecutar(raiz: Path) -> dict:
    global _PARA_CACHE
    _PARA_CACHE = _load_para_evidence(raiz)
    activos, historicos = cargar_suplementos(raiz)
    catalog = cargar_catalogo(raiz, activos, historicos)
    vig = json.loads((raiz / 'data' / 'vigente.json').read_text(encoding='utf-8'))
    titulos = {r['id']: r.get('titulo', r['id']) for r in vig}
    for sid, meta in historicos.items():
        titulos[sid] = meta.get('note', sid)
    titulos.setdefault(TAX, 'Llei 21/2014, de bases de l’ordenament tributari (suplement)')
    titulos.setdefault('L2022031', 'Llei 31/2022 (suplement)')
    titulos.setdefault('L2003010', 'Llei 10/2003, de finances comunals (suplement)')
    titulos.setdefault('L2021010', 'Llei 10/2021, d’ajuts a l’estudi (suplement)')

    body_cache = {}
    single_structures = {}
    groups = defaultdict(list)

    totals = Counter()
    by_tier = defaultdict(Counter)
    by_binding = Counter()
    residuals = Counter()
    outside_snapshot = Counter()
    alias_upgrades = Counter()
    span_disambiguated = 0

    campos = [
        'linea_csv', 'origen', 'situacion_origen', 'cuerpo', 'desde', 'cita', 'art', 'apt',
        'vinculacion', 'capa', 'confianza', 'desambiguada', 'riesgo_predecesor',
        'residual', 'alias_de', 'destino', 'situacion_destino', 'estado', 'estado_lean',
    ]

    citas_path = raiz / 'results' / 'citas.csv'
    csv_out = raiz / 'results' / 'cruzadas.csv'
    with citas_path.open(newline='', encoding='utf-8') as src, csv_out.open('w', newline='', encoding='utf-8') as out:
        reader = csv.DictReader(src)
        writer = csv.writer(out)
        writer.writerow(campos)
        for row in reader:
            if row['estado'] != 'no_comprobada':
                continue
            res = bind_row(row['norma'], row['contexto'], row['cita'])
            source = row['norma']
            target = res.target
            origin = catalog.get(target, '')
            key = a_lean.codigo(row['art'])
            section = int(row['apt']) if row['apt'] else None

            if res.span_disambiguated:
                span_disambiguated += 1
            if res.alias_from:
                alias_upgrades[f'{res.alias_from}->{target}'] += 1

            if not target:
                status = res.residual_kind or res.binding
                e_lean = ''
                residuals[status] += 1
            else:
                if target not in body_cache:
                    body_cache[target] = cargar_cuerpos(raiz, target, catalog, activos, historicos)
                bodies = body_cache[target]
                status = clasificar(bodies, key, section, in_catalog=bool(origin), is_self=(source == target))
                e_lean = ''
                if status == 'outside-snapshot':
                    outside_snapshot[target] += 1
                elif status not in ('self', 'unsupported-key', 'zero-body', 'multi-body-unresolved'):
                    (single_structures[target],) = bodies.values()
                    e_lean = estado_nucleo(status)
                    groups[target].append((reader.line_num, key, section, res.tier, e_lean))

            totals[status] += 1
            by_tier[res.tier][status] += 1
            by_binding[res.binding] += 1
            writer.writerow([
                reader.line_num, source, catalog.get(source, ''), row['cuerpo'], row['desde'],
                row['cita'], row['art'], row['apt'], res.binding, res.tier, res.confidence,
                'true' if res.span_disambiguated else 'false',
                'true' if res.predecessor_risk else 'false',
                res.residual_kind, res.alias_from, target, origin, status, e_lean,
            ])

    n_citas_lean, n_fallos_lean = escribir_lean(raiz, groups, single_structures, titulos)
    total_rows = sum(totals.values())
    bound_rows = total_rows - sum(residuals.values())
    resumen = {
        'filas_no_comprobadas': total_rows,
        'vinculadas': bound_rows,
        'porcentaje_vinculado': round(100.0 * bound_rows / total_rows, 2) if total_rows else 0.0,
        'comprobadas_en_lean': n_citas_lean,
        'fallos_en_lean': n_fallos_lean,
        'normas_destino_en_lean': len(groups),
        'desambiguadas_en_ventana': span_disambiguated,
        'alias_catalogo': dict(alias_upgrades),
        'suplementos_activos': sorted(activos),
        'suplementos_historicos': sorted(historicos),
        'resultados': dict(totals.most_common()),
        'por_capa': {k: dict(v.most_common()) for k, v in sorted(by_tier.items())},
        'por_vinculacion': dict(by_binding.most_common()),
        'residuales': dict(residuals.most_common()),
        'fuera_de_catalogo': dict(outside_snapshot.most_common()),
    }
    (raiz / 'results' / 'cruzadas.json').write_text(
        json.dumps(resumen, indent=1, ensure_ascii=False) + '\n', encoding='utf-8'
    )
    return resumen


def main() -> None:
    raiz = Path(sys.argv[1]) if len(sys.argv) > 1 else Path('.')
    r = ejecutar(raiz)
    print(
        f"{r['filas_no_comprobadas']} remisiones no_comprobada; "
        f"{r['vinculadas']} vinculadas ({r['porcentaje_vinculado']}%); "
        f"{r['comprobadas_en_lean']} comprobadas en Lean ({r['normas_destino_en_lean']} normas destino), "
        f"{r['fallos_en_lean']} no resuelven"
    )


if __name__ == '__main__':
    main()
