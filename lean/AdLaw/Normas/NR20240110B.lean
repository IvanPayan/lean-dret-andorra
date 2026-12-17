import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 10 de gener del 2024, de les prestacions de reembossament de despeses de desplaçament i d’allotjament (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20240110B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨0, 4194304000, some 2, false⟩]

/-- Reglament, del 10 de gener del 2024, de les prestacions de reembossament de despeses de desplaçament i d’allotjament

1 remisiones internas, 0 no resuelven. -/
theorem «R20240110B».remisiones : bienFormada «R20240110B» = true ∧ fallos «R20240110B» = [] := by
  decide +kernel

end AdLaw.Normas
