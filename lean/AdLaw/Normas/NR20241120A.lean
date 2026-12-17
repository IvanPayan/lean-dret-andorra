import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 20 de novembre del 2024, dels preus assequibles del parc públic d’habitatge del Govern (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20241120A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩]
  citas := []

/-- Reglament, del 20 de novembre del 2024, dels preus assequibles del parc públic d’habitatge del Govern

0 remisiones internas, 0 no resuelven. -/
theorem «R20241120A».remisiones : bienFormada «R20241120A» = true ∧ fallos «R20241120A» = [] := by
  decide +kernel

end AdLaw.Normas
