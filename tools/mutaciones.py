"""Pruebas de mutación (versión reducida de tools/mutaciones.py de lean-spanish-law): comprueban que Lean
rechaza un teorema o unos datos alterados. Sobre el módulo de una norma con fallos y otro sin ellos:

- control: el fichero sin cambios tiene que compilar;
- quita:   borra un fallo de la lista del teorema (callaría una remisión que no resuelve);
- añade:   mete un fallo inventado en una lista vacía (acusaría a una remisión que resuelve);
- cambia:  cambia el estado de un fallo («sinContenido» por «articuloNoExiste»);
- dato:    marca como vacío el primer artículo citado de una norma sin fallos, sin tocar el teorema.

Necesita `lake build` hecho. Escribe results/mutaciones.json. Uso: python3 -I tools/mutaciones.py RAIZ
"""
import os, sys, re, glob, subprocess, tempfile, json

raiz = sys.argv[1]
lean = os.path.join(raiz, 'lean')
tmp = tempfile.mkdtemp()

def compila(texto, nombre):
    p = os.path.join(tmp, nombre + '.lean')
    open(p, 'w', encoding='utf-8').write(texto)
    r = subprocess.run(['lake', 'env', 'lean', p], cwd=lean, capture_output=True, text=True)
    return r.returncode == 0

LISTA = re.compile(r'(^theorem (\S+) : .*? = )\[(.*?)\](?= := by)', re.S | re.M)
mods = sorted(glob.glob(os.path.join(lean, 'AdLaw', 'Normas', '*.lean')))
lleno = next(((m, open(m, encoding='utf-8').read()) for m in mods if LISTA.search(open(m, encoding='utf-8').read()).group(3).strip()), None)
vacio = next(((m, open(m, encoding='utf-8').read()) for m in mods if not LISTA.search(open(m, encoding='utf-8').read()).group(3).strip()), None)
res = []
def prueba(nombre, mod, texto, debe_compilar):
    ok = compila(texto, nombre)
    res.append(dict(mutacion=nombre, modulo=os.path.relpath(mod, raiz), debe='compilar' if debe_compilar else 'fallar',
                    compila=ok, correcto=ok == debe_compilar))
    print(res[-1])
if lleno:
    mod, txt = lleno; m = LISTA.search(txt)
    its = re.findall(r'⟨[^⟩]*⟩', m.group(3))
    prueba('control_con_fallos', mod, txt, True)
    prueba('quita', mod, txt[:m.start(3)] + ', '.join(its[1:]) + txt[m.end(3):], False)
    est = re.search(r'\.(\w+)', its[0]).group(1)
    otro = 'articuloNoExiste' if est != 'articuloNoExiste' else 'sinContenido'
    prueba('cambia', mod, txt[:m.start(3)] + m.group(3).replace('.' + est, '.' + otro, 1) + txt[m.end(3):], False)
if vacio:
    mod, txt = vacio; m = LISTA.search(txt)
    prueba('control_sin_fallos', mod, txt, True)
    prueba('añade', mod, txt[:m.start(3)] + '⟨0, .articuloNoExiste⟩' + txt[m.end(3):], False)
    cita = re.search(r'citas := \[\s*⟨\d+, (\d+),', txt).group(1)
    art = re.search(r'⟨%s, (\[[^\]]*\]), false, ' % cita, txt)
    prueba('dato', mod, txt[:art.start()] + f'⟨{cita}, {art.group(1)}, true, ' + txt[art.end():], False)
json.dump(res, open(os.path.join(raiz, 'results', 'mutaciones.json'), 'w'), indent=1, ensure_ascii=False)
print('mutaciones:', sum(r['correcto'] for r in res), 'de', len(res), 'correctas')
sys.exit(0 if all(r['correcto'] for r in res) else 1)
