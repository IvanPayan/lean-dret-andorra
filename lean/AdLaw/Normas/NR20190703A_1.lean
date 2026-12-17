import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 3 de juliol del 2019, de caça (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20190703A_1» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [1, 2], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [1, 2, 3], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩,
    ⟨39845888000, [1, 2], false, true⟩,
    ⟨41943040000, [1, 2, 3], false, true⟩,
    ⟨44040192000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨48234496000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨50331648000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨52428800000, [], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4], false, true⟩,
    ⟨56623104000, [1, 2, 3, 4], false, true⟩,
    ⟨58720256000, [1, 2, 3], false, true⟩,
    ⟨60817408000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨62914560000, [1, 2, 3], false, true⟩,
    ⟨65011712000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨67108864000, [1, 2], false, true⟩,
    ⟨69206016000, [1, 2], false, true⟩,
    ⟨71303168000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨73400320000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨75497472000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨77594624000, [1, 2], false, true⟩,
    ⟨79691776000, [1, 2], false, true⟩,
    ⟨81788928000, [1, 2, 3], false, true⟩,
    ⟨83886080000, [1, 2, 3, 4], false, true⟩,
    ⟨85983232000, [1, 2, 3], false, true⟩,
    ⟨88080384000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨90177536000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨92274688000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16], false, true⟩,
    ⟨94371840000, [1, 2, 3, 4], false, true⟩]
  citas := [
    ⟨0, 4194304000, none, true⟩,
    ⟨2, 4194304000, none, true⟩,
    ⟨6, 4194304000, none, false⟩,
    ⟨1, 6291456000, none, true⟩,
    ⟨3, 6291456000, none, true⟩,
    ⟨7, 6291456000, none, false⟩,
    ⟨4, 8388608000, none, true⟩,
    ⟨8, 8388608000, none, false⟩,
    ⟨10, 12582912000, none, true⟩,
    ⟨14, 12582912000, none, true⟩,
    ⟨15, 12582912000, none, true⟩,
    ⟨9, 37748736000, some 1, true⟩,
    ⟨11, 60817408000, none, false⟩,
    ⟨12, 67108864000, none, false⟩,
    ⟨13, 67108864000, none, false⟩,
    ⟨18, 81788928000, none, false⟩,
    ⟨19, 81788928000, none, false⟩,
    ⟨16, 83886080000, none, true⟩,
    ⟨17, 83886080000, none, true⟩,
    ⟨20, 83886080000, some 3, false⟩,
    ⟨21, 83886080000, none, true⟩,
    ⟨25, 83886080000, some 3, false⟩,
    ⟨26, 83886080000, some 3, false⟩,
    ⟨29, 83886080000, some 3, false⟩,
    ⟨27, 85983232000, some 2, false⟩,
    ⟨28, 85983232000, some 3, false⟩,
    ⟨5, 90177536000, some 7, true⟩,
    ⟨22, 90177536000, some 2, true⟩,
    ⟨23, 90177536000, some 3, true⟩,
    ⟨24, 90177536000, some 4, true⟩]

/-- Reglament, del 3 de juliol del 2019, de caça (Text refós sense caràcter oficial)

30 remisiones internas, 0 no resuelven. -/
theorem «R20190703A_1».remisiones : bienFormada «R20190703A_1» = true ∧ fallos «R20190703A_1» = [] := by
  decide +kernel

end AdLaw.Normas
