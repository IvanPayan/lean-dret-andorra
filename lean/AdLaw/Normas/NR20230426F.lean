import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 26 d'abril del 2023, per a la realització de treballs o activitats que modifiquin l’estat actual del terreny i sobre els estudis geològics i geotècnics per atorgar llicències de construcció (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20230426F» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩]
  citas := []

/-- Reglament, del 26 d'abril del 2023, per a la realització de treballs o activitats que modifiquin l’estat actual del terreny i sobre els estudis geològics i geotècnics per atorgar llicències de construcció

0 remisiones internas, 0 no resuelven. -/
theorem «R20230426F».remisiones : bienFormada «R20230426F» = true ∧ fallos «R20230426F» = [] := by
  decide +kernel

end AdLaw.Normas
