import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 23 d'abril del 2025, de la Comissió Nacional de Prevenció de la Violència de Gènere i Domèstica (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20250423B» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6], false, true⟩]
  citas := []

/-- Reglament, del 23 d'abril del 2025, de la Comissió Nacional de Prevenció de la Violència de Gènere i Domèstica

0 remisiones internas, 0 no resuelven. -/
theorem «R20250423B».remisiones : bienFormada «R20250423B» = true ∧ fallos «R20250423B» = [] := by
  decide +kernel

end AdLaw.Normas
