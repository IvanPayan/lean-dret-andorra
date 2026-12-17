import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 29 de juliol del 2026, de funcionament de la Prova pilot del pacient crònic complex (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20260729C» : Norma where
  articulos := [
    ⟨2097152000, [1], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨12582912000, [1, 2, 3, 5, 6], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩]
  citas := []

/-- Reglament, del 29 de juliol del 2026, de funcionament de la Prova pilot del pacient crònic complex

0 remisiones internas, 0 no resuelven. -/
theorem «R20260729C».remisiones : bienFormada «R20260729C» = true ∧ fallos «R20260729C» = [] := by
  decide +kernel

end AdLaw.Normas
