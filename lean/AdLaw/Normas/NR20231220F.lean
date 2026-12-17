import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 20 de desembre del 2023, de classificació administrativa de contractistes (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20231220F» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨27262976000, [1, 2, 3], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [1, 2, 3], false, true⟩,
    ⟨33554432000, [1, 2, 3], false, true⟩,
    ⟨35651584000, [1, 2], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], false, true⟩,
    ⟨44040192000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨46137344000, [], false, true⟩,
    ⟨48234496000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨50331648000, [1, 2], false, true⟩,
    ⟨52428800000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨54525952000, [], false, true⟩,
    ⟨56623104000, [], false, true⟩,
    ⟨58720256000, [], false, true⟩,
    ⟨60817408000, [], false, true⟩]
  citas := [
    ⟨2, 16777216000, some 4, false⟩,
    ⟨11, 16777216000, some 4, true⟩,
    ⟨1, 18874368000, some 1, true⟩,
    ⟨3, 20971520000, some 2, false⟩,
    ⟨4, 23068672000, none, false⟩,
    ⟨0, 25165824000, none, false⟩,
    ⟨5, 25165824000, none, false⟩,
    ⟨6, 27262976000, none, false⟩,
    ⟨7, 31457280000, none, false⟩,
    ⟨9, 39845888000, none, true⟩,
    ⟨10, 41943040000, none, true⟩,
    ⟨8, 44040192000, none, true⟩,
    ⟨12, 50331648000, none, true⟩,
    ⟨13, 52428800000, none, true⟩]

/-- Reglament, del 20 de desembre del 2023, de classificació administrativa de contractistes

14 remisiones internas, 0 no resuelven. -/
theorem «R20231220F».remisiones : bienFormada «R20231220F» = true ∧ fallos «R20231220F» = [] := by
  decide +kernel

end AdLaw.Normas
