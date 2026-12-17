import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 26 de juny del 2024, regulador del procés de nomenament, substitució, remoció i renovació dels membres de la Comissió de Seguiment del Pla de Pensions de la Funció Pública (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20240626A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, false⟩,
    ⟨1, 27262976000, none, false⟩]

/-- Reglament, del 26 de juny del 2024, regulador del procés de nomenament, substitució, remoció i renovació dels membres de la Comissió de Seguiment del Pla de Pensions de la Funció Pública

2 remisiones internas, 0 no resuelven. -/
theorem «R20240626A».remisiones : bienFormada «R20240626A» = true ∧ fallos «R20240626A» = [] := by
  decide +kernel

end AdLaw.Normas
