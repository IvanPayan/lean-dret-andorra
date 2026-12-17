import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 28 de febrer del 2023, de la uniformitat, de les divises, dels distintius d’identificació i de les denominacions dels graus i les categories dels membres del Cos de Policia (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20240228C» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, true⟩]

/-- Reglament, del 28 de febrer del 2023, de la uniformitat, de les divises, dels distintius d’identificació i de les denominacions dels graus i les categories dels membres del Cos de Policia

1 remisiones internas, 0 no resuelven. -/
theorem «R20240228C».remisiones : bienFormada «R20240228C» = true ∧ fallos «R20240228C» = [] := by
  decide +kernel

end AdLaw.Normas
