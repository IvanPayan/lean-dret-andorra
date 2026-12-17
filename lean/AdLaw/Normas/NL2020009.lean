import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 9/2020, del 25 de juny, de mesures de racionalització econòmica i de recursos humans del sector públic i de reducció salarial dels càrrecs electes i de lliure designació de les entitats públiques (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2020009» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩]
  citas := [
    ⟨1, 4194304000, none, false⟩,
    ⟨3, 4194304000, none, false⟩,
    ⟨2, 6291456000, none, false⟩,
    ⟨4, 6291456000, none, false⟩,
    ⟨0, 10485760000, none, false⟩,
    ⟨5, 10485760000, none, false⟩]

/-- Llei 9/2020, del 25 de juny, de mesures de racionalització econòmica i de recursos humans del sector públic i de reducció salarial dels càrrecs electes i de lliure designació de les entitats públiques

6 remisiones internas, 0 no resuelven. -/
theorem «L2020009».remisiones : bienFormada «L2020009» = true ∧ fallos «L2020009» = [] := by
  decide +kernel

end AdLaw.Normas
