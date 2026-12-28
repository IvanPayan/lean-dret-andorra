import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 29 de juliol del 2026, de l’accés a l’Assistència Sanitària Pública (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20260729B» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨31457280000, [1, 2], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨41943040000, [], false, true⟩]
  citas := [
    ⟨7, 10485760000, none, false⟩,
    ⟨4, 16777216000, none, false⟩,
    ⟨2, 20971520000, none, false⟩,
    ⟨8, 20971520000, none, false⟩,
    ⟨3, 23068672000, none, false⟩,
    ⟨9, 23068672000, none, false⟩,
    ⟨0, 25165824000, none, false⟩,
    ⟨5, 25165824000, none, false⟩,
    ⟨10, 25165824000, none, false⟩,
    ⟨11, 27262976000, none, false⟩,
    ⟨12, 29360128000, none, false⟩,
    ⟨1, 31457280000, none, false⟩,
    ⟨6, 31457280000, some 2, true⟩]

/-- Reglament, del 29 de juliol del 2026, de l’accés a l’Assistència Sanitària Pública

13 remisiones internas, 0 no resuelven. -/
theorem «R20260729B».remisiones : bienFormada «R20260729B» = true ∧ fallos «R20260729B» = [] := by
  decide +kernel

end AdLaw.Normas
