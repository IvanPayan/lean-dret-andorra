import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 7 de desembre del 2022, relatiu als centres de tractament tèrmic de residus (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20221207H» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨46137344000, [1, 2, 3], false, true⟩,
    ⟨48234496000, [1, 2, 3], false, true⟩,
    ⟨50331648000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨52428800000, [], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨56623104000, [1, 2, 3, 4], false, true⟩,
    ⟨58720256000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨60817408000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨62914560000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨65011712000, [1, 2, 3], false, true⟩,
    ⟨67108864000, [], false, true⟩,
    ⟨69206016000, [1, 2], false, true⟩,
    ⟨71303168000, [1, 2], false, true⟩,
    ⟨73400320000, [], false, true⟩]
  citas := [
    ⟨29, 6291456000, none, false⟩,
    ⟨2, 8388608000, some 9, true⟩,
    ⟨19, 18874368000, none, false⟩,
    ⟨23, 18874368000, none, false⟩,
    ⟨30, 18874368000, none, false⟩,
    ⟨4, 20971520000, none, false⟩,
    ⟨31, 20971520000, some 5, false⟩,
    ⟨5, 35651584000, none, false⟩,
    ⟨6, 35651584000, none, false⟩,
    ⟨7, 35651584000, none, false⟩,
    ⟨8, 35651584000, none, false⟩,
    ⟨11, 35651584000, none, false⟩,
    ⟨12, 35651584000, none, false⟩,
    ⟨14, 35651584000, none, true⟩,
    ⟨15, 35651584000, none, false⟩,
    ⟨17, 35651584000, none, false⟩,
    ⟨18, 35651584000, none, false⟩,
    ⟨3, 44040192000, none, true⟩,
    ⟨16, 44040192000, none, false⟩,
    ⟨13, 48234496000, none, false⟩,
    ⟨24, 54525952000, none, false⟩,
    ⟨28, 54525952000, none, false⟩,
    ⟨0, 58720256000, none, false⟩,
    ⟨1, 58720256000, none, false⟩,
    ⟨20, 58720256000, none, false⟩,
    ⟨25, 58720256000, none, false⟩,
    ⟨9, 60817408000, none, false⟩,
    ⟨10, 60817408000, none, false⟩,
    ⟨21, 60817408000, none, false⟩,
    ⟨26, 60817408000, none, false⟩,
    ⟨22, 62914560000, none, false⟩,
    ⟨27, 62914560000, none, false⟩]

/-- Reglament, del 7 de desembre del 2022, relatiu als centres de tractament tèrmic de residus

32 remisiones internas, 0 no resuelven. -/
theorem «R20221207H».remisiones : bienFormada «R20221207H» = true ∧ fallos «R20221207H» = [] := by
  decide +kernel

end AdLaw.Normas
