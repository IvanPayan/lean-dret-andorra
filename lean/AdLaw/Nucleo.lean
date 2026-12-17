/-! Núcleo de la comprobación. Copia literal de `lean/EsLaw/Nucleo.lean` de lean-spanish-law
    (https://github.com/IvanPayan/lean-spanish-law); solo cambia el espacio de nombres. -/
namespace AdLaw

inductive Estado | ok | articuloNoExiste | apartadoNoExiste | sinContenido | caducado | numeroAntiguo
  deriving DecidableEq, Repr

structure Articulo where
  clave : Nat
  apartados : List Nat := []
  sinContenido : Bool := false
  unico : Bool := true

structure Cita where
  n : Nat
  clave : Nat
  apartado : Option Nat := none
  explicita : Bool := false

structure Norma where
  articulos : List Articulo
  caducados : List Nat := []
  renumerados : List Nat := []
  citas : List Cita

structure Fallo where
  cita : Nat
  estado : Estado
  deriving DecidableEq, Repr

def creciente : List Nat → Bool
  | a :: b :: r => a < b && creciente (b :: r)
  | _ => true

def noDecreciente : List Nat → Bool
  | a :: b :: r => a ≤ b && noDecreciente (b :: r)
  | _ => true

def bienFormada (n : Norma) : Bool :=
  creciente (n.articulos.map (·.clave)) && noDecreciente (n.citas.map (·.clave))

def saltar (k : Nat) : List Articulo → List Articulo
  | [] => []
  | a :: as => if a.clave < k then saltar k as else a :: as

def ausente (n : Norma) (c : Cita) : Estado :=
  if n.renumerados.contains c.clave then .numeroAntiguo
  else if n.caducados.contains c.clave then .caducado
  else .articuloNoExiste

def contra (a : Articulo) (c : Cita) : Estado :=
  if a.sinContenido then .sinContenido
  else match c.apartado with
    | some k => if a.unico && !a.apartados.isEmpty && !a.apartados.contains k then .apartadoNoExiste else .ok
    | none => .ok

/-- Estado de la cita `c` mirando solo el primer artículo que queda tras `saltar`. -/
def estadoTras (n : Norma) (c : Cita) : List Articulo → Estado
  | a :: _ => if a.clave == c.clave then contra a c else ausente n c
  | [] => ausente n c

def recorrer (n : Norma) : List Articulo → List Cita → List Fallo
  | _, [] => []
  | as, c :: cs =>
    let as' := saltar c.clave as
    let e := estadoTras n c as'
    if e == .ok then recorrer n as' cs else ⟨c.n, e⟩ :: recorrer n as' cs

def fallos (n : Norma) : List Fallo := recorrer n n.articulos n.citas

end AdLaw
