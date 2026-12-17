import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei reguladora de les ordinacions dins el marc de la Constitució, del 3 de setembre de 1993  (texto servido por el Portal Jurídic el 2026-12-16) -/
def «L19930903K» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩]
  citas := []

/-- Llei reguladora de les ordinacions dins el marc de la Constitució, del 3 de setembre de 1993 

0 remisiones internas, 0 no resuelven. -/
theorem «L19930903K».remisiones : bienFormada «L19930903K» = true ∧ fallos «L19930903K» = [] := by
  decide +kernel

end AdLaw.Normas
