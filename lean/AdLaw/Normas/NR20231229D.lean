import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 29 de desembre del 2023, de l’impost sobre la renda de les persones físiques (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20231229D» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨20971520064, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [1, 2, 3], false, true⟩,
    ⟨29360128000, [1, 2], false, true⟩,
    ⟨31457280000, [1, 2, 3], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨44040192000, [1, 2, 3], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨48234496000, [1, 2, 3, 4], false, true⟩,
    ⟨50331648000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨52428800000, [1, 2, 3], false, true⟩,
    ⟨54525952000, [], false, true⟩,
    ⟨56623104000, [1, 2], false, true⟩,
    ⟨58720256000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨60817408000, [1, 2, 3], false, true⟩,
    ⟨62914560000, [], false, true⟩,
    ⟨65011712000, [], false, true⟩,
    ⟨67108864000, [], false, true⟩,
    ⟨69206016000, [1, 2], false, true⟩,
    ⟨71303168000, [1, 2], false, true⟩,
    ⟨73400320000, [], false, true⟩,
    ⟨75497472000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨77594624000, [1, 2, 3, 4], false, true⟩,
    ⟨79691776000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨81788928000, [1, 2, 3, 4], false, true⟩,
    ⟨83886080000, [1], false, true⟩,
    ⟨85983232000, [1, 2], false, true⟩,
    ⟨88080384000, [1, 2], false, true⟩,
    ⟨90177536000, [1, 2, 3], false, true⟩,
    ⟨92274688000, [], false, true⟩]
  citas := [
    ⟨0, 10485760000, none, true⟩,
    ⟨2, 10485760000, none, true⟩,
    ⟨1, 12582912000, none, true⟩,
    ⟨3, 12582912000, none, true⟩,
    ⟨4, 41943040000, none, true⟩,
    ⟨5, 41943040000, none, true⟩,
    ⟨35, 44040192000, none, false⟩,
    ⟨10, 50331648000, none, false⟩,
    ⟨17, 50331648000, some 5, true⟩,
    ⟨18, 50331648000, some 6, false⟩,
    ⟨20, 50331648000, none, false⟩,
    ⟨24, 50331648000, none, false⟩,
    ⟨27, 50331648000, none, false⟩,
    ⟨11, 52428800000, none, false⟩,
    ⟨15, 52428800000, none, false⟩,
    ⟨21, 52428800000, none, false⟩,
    ⟨23, 52428800000, none, false⟩,
    ⟨6, 54525952000, none, false⟩,
    ⟨8, 54525952000, none, true⟩,
    ⟨9, 54525952000, none, false⟩,
    ⟨19, 54525952000, none, false⟩,
    ⟨7, 58720256000, none, false⟩,
    ⟨12, 58720256000, some 1, false⟩,
    ⟨22, 58720256000, some 1, false⟩,
    ⟨25, 58720256000, none, false⟩,
    ⟨28, 58720256000, none, false⟩,
    ⟨30, 58720256000, some 3, false⟩,
    ⟨31, 58720256000, none, false⟩,
    ⟨13, 60817408000, some 1, false⟩,
    ⟨16, 60817408000, some 1, false⟩,
    ⟨26, 60817408000, none, false⟩,
    ⟨29, 60817408000, none, false⟩,
    ⟨32, 60817408000, none, false⟩,
    ⟨33, 69206016000, some 1, false⟩,
    ⟨34, 69206016000, some 1, false⟩,
    ⟨14, 71303168000, some 1, false⟩,
    ⟨36, 79691776000, none, false⟩,
    ⟨37, 79691776000, some 6, false⟩]

/-- Reglament, del 29 de desembre del 2023, de l’impost sobre la renda de les persones físiques (Text refós sense caràcter oficial)

38 remisiones internas, 0 no resuelven. -/
theorem «R20231229D».remisiones : bienFormada «R20231229D» = true ∧ fallos «R20231229D» = [] := by
  decide +kernel

end AdLaw.Normas
