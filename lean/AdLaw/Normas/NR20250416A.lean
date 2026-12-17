import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 16 d’abril del 2025, de l’impost sobre la inversió estrangera immobiliària al Principat d’Andorra (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20250416A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩]
  citas := [
    ⟨1, 16777216000, some 4, true⟩,
    ⟨0, 27262976000, none, false⟩]

/-- Reglament, del 16 d’abril del 2025, de l’impost sobre la inversió estrangera immobiliària al Principat d’Andorra

2 remisiones internas, 0 no resuelven. -/
theorem «R20250416A».remisiones : bienFormada «R20250416A» = true ∧ fallos «R20250416A» = [] := by
  decide +kernel

end AdLaw.Normas
