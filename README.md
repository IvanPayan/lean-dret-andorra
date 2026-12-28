# lean-dret-andorra

[![lean](https://github.com/IvanPayan/lean-dret-andorra/actions/workflows/lean.yml/badge.svg)](https://github.com/IvanPayan/lean-dret-andorra/actions/workflows/lean.yml)

Auditoria en Lean 4 de les remissions internes de la legislació vigent del Principat d'Andorra, a partir del text
consolidat del [Portal jurídic del Principat d'Andorra](https://www.portaljuridicandorra.ad). Segueix el mètode de
[`lean-spanish-law`](https://github.com/IvanPayan/lean-spanish-law).

**Estat: en construcció.** El corpus són els 880 documents que el Portal marcava com a vigents o pendents d'entrar
en vigor el 16/12/2026 (277 lleis, 601 reglaments i 2 d'altres). De les 79 remissions que no resolen, 33 s'han
confirmat com a errors llegint les normes al BOPA (17–28/12/2026) i 1 queda dubtosa.

Les remissions que no resolen i la seva revisió es poden consultar a l'
[explorador web](https://ivanpayan.github.io/lean-dret-andorra/) ([`results/explorador.html`](results/explorador.html)).

## Què fa

1. Llegeix l'índex per anys del Portal jurídic i en treu el catàleg, amb la situació de cada document.
2. Descarrega el text consolidat de cada norma vigent (una petició cada 10 segons, com demana el `robots.txt`).
3. N'extreu l'estructura (articles i apartats) i les remissions a articles de la mateixa norma («article 15.2»,
   «apartat 2 de l'article 62», «articles 3, 5 i 22»).
4. Ho aboca com a dades de Lean i demostra amb `decide +kernel`, norma per norma, la llista exacta de remissions
   que no resolen. Si la llista que prediu el detector no coincideix amb la que calcula Lean, no compila.
5. Cada remissió que no resol es revisa a mà i es classifica: error real, excepció comprensible (transitòria,
   norma esgotada, remissió redirigida) o no és error.

## Resultats (text descarregat el 16 i 17 de desembre del 2026)

| | Documents | Articles | Remissions comprovades | No resolen |
|---|---:|---:|---:|---:|
| Lleis | 277 | 13.869 | 6.518 | 47 |
| Reglaments | 601 | 13.169 | 5.234 | 32 |
| Altres | 2 | 181 | 33 | 0 |
| **Total** | **880** | **27.219** | **11.785** | **79** |

Lean demostra 892 teoremes (un per cada text amb articles: 418 documents en porten més d'un, per exemple el decret
i el reglament que aprova), sense `sorry`, sense `native_decide` i només amb els axiomes estàndard.

S'han detectat 17.833 cites a articles (excloses 195 línies d'índex imprès dins l'article únic de dos decrets
d'aprovació). 6.048 no es comproven perquè remeten a una altra norma o són ambigües, i 0 queden en textos sense
articles numerats.

Revisió a mà de les 79 que no resolen ([`data/revision_fallos.tsv`](data/revision_fallos.tsv)):

| Veredicte | Remissions | Què vol dir |
|---|---:|---|
| `R` | 33 | Error real, confirmat al BOPA (18 normes): una reforma posterior deroga, elimina o renumera el precepte citat sense adaptar la cita (19); la cita ja neix trencada en una llei de reforma (5); o és una errada d'origen de la norma publicada (9). La nota de cada fila dona el butlletí, la data i el document llegits. |
| `X` | 13 | Excepció comprensible: disposició transitòria que cita la redacció anterior. |
| `F` | 32 | No és error: remet a una altra norma sense anomenar-la al mateix paràgraf. |
| `?` | 1 | Dubtosa: la Llei 6/2014 deroga el capítol VI de la Llei de garantia dels drets de les persones amb discapacitat «pel que fa als serveis socials i sociosanitaris», i no és clar si l'article 36 citat queda derogat del tot. |

La confirmació s'ha fet llegint al BOPA el text publicat de cada norma i de la reforma que origina l'error; no s'ha
cercat si una correcció d'errata posterior l'ha esmenat (el text del Portal, que les incorpora, encara el mostra).

## Reproduir

Cal Python 3.9 o posterior, només amb la biblioteca estàndard, i [elan](https://github.com/leanprover/elan) per a
Lean 4.36. No fa servir Mathlib.

```bash
cd lean && lake build
```

```bash
./reproducir.sh
```

La primera ordre només comprova les demostracions. La segona refà l'anàlisi; amb `--desde-cero` torna a descarregar
els textos del Portal (unes 5 hores, amb pauses; es pot interrompre i reprendre).

## Límits

- Només es comproven remissions a articles i apartats numerats de la mateixa norma. Les remissions a altres normes
  vindran després.
- Tres fitxes de situació (`R20190703A_1`, `L2021010_F`, `L2024018_E1`) no s'han pogut descarregar (error 404).
- El detector és una heurística. Lean garanteix que el càlcul sobre les dades extretes és correcte, no que
  l'extracció ho sigui: per això cada candidat es revisa a mà.
- El Portal no conté tot el dret vigent: és complet per a les lleis des del 2012 i els reglaments del Govern des del
  2020; de les anteriors només hi ha una selecció. No hi ha ordinacions dels comuns ni tractats.
- La revisió s'ha fet amb assistents d'IA (Claude). No és la revisió d'un jurista.

## Font i avís

Dades extretes del Portal jurídic del Principat d'Andorra. Els textos consolidats del Portal no tenen caràcter
oficial; l'únic text autèntic és el del Butlletí Oficial del Principat d'Andorra. Aquest repositori no redistribueix
els textos: publica només dades derivades (estructura, remissions, teoremes), cites breus de context i les empremtes
SHA-256 del que es va descarregar. Ni el Govern d'Andorra ni el Servei del BOPA participen en aquest projecte.

## Llicència i citació

- **Codi** (`tools/`, `reproducir.sh` i el projecte Lean de `lean/`): llicència MIT ([`LICENSE`](LICENSE)).
- **Dades, anàlisi i documentació** (`data/`, `results/`, `lean/citas_lean.csv` i aquest README, incloses la revisió
  a mà i les conclusions): Creative Commons Reconeixement 4.0 Internacional
  ([`LICENSE-CC-BY-4.0`](LICENSE-CC-BY-4.0)). Se'n pot fer qualsevol ús, també comercial, sempre que se'n reconegui
  l'autoria i s'indiqui si s'hi han fet canvis.

Aquestes llicències cobreixen només l'obra pròpia; no afecten els textos normatius ni els drets del Portal jurídic i
del BOPA sobre els seus continguts.

Per citar l'estudi, feu servir [`CITATION.cff`](CITATION.cff) (botó «Cite this repository» de GitHub):

> Payan, Ivan (2026). *lean-dret-andorra: auditoria en Lean 4 de les remissions internes de la legislació vigent del
> Principat d'Andorra*. <https://github.com/IvanPayan/lean-dret-andorra>
