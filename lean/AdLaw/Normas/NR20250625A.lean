import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 25 de juny del 2025, de l’estructura orgànica del Departament de Policia (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20250625A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13], false, true⟩]
  citas := [
    ⟨0, 12582912000, none, true⟩]

/-- Reglament, del 25 de juny del 2025, de l’estructura orgànica del Departament de Policia

1 remisiones internas, 0 no resuelven. -/
theorem «R20250625A».remisiones : bienFormada «R20250625A» = true ∧ fallos «R20250625A» = [] := by
  decide +kernel

end AdLaw.Normas
