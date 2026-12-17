import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 26 de maig del 2021, de les capacitacions professionals de seguretat i qualitat industrial (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20210526C» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [], false, true⟩]
  citas := [
    ⟨4, 8388608000, none, false⟩,
    ⟨12, 8388608000, none, false⟩,
    ⟨0, 10485760000, none, false⟩,
    ⟨3, 10485760000, none, false⟩,
    ⟨8, 10485760000, none, false⟩,
    ⟨9, 10485760000, none, false⟩,
    ⟨1, 14680064000, none, false⟩,
    ⟨10, 14680064000, none, false⟩,
    ⟨2, 16777216000, none, false⟩,
    ⟨11, 16777216000, none, false⟩,
    ⟨6, 27262976000, none, false⟩,
    ⟨7, 29360128000, none, false⟩,
    ⟨5, 35651584000, none, false⟩]

/-- Reglament, del 26 de maig del 2021, de les capacitacions professionals de seguretat i qualitat industrial

13 remisiones internas, 0 no resuelven. -/
theorem «R20210526C».remisiones : bienFormada «R20210526C» = true ∧ fallos «R20210526C» = [] := by
  decide +kernel

end AdLaw.Normas
