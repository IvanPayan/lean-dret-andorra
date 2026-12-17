import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 13 de maig del 2020, regulador de la tramitació administrativa en l’àmbit del Reglament energètic en l’edificació (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20200513I» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩]
  citas := []

/-- Reglament, del 13 de maig del 2020, regulador de la tramitació administrativa en l’àmbit del Reglament energètic en l’edificació

0 remisiones internas, 0 no resuelven. -/
theorem «R20200513I».remisiones : bienFormada «R20200513I» = true ∧ fallos «R20200513I» = [] := by
  decide +kernel

end AdLaw.Normas
