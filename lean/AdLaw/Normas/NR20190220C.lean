import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 20 de febrer del 2019, relatiu a la identificació, el registre, les normes zoosanitàries i el moviment no comercial dels animals de companyia (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20190220C» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [1, 2], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [1, 2, 3], false, true⟩,
    ⟨52428800000, [1, 2], false, true⟩,
    ⟨54525952000, [], false, true⟩,
    ⟨56623104000, [1, 2, 3], false, true⟩,
    ⟨58720256000, [], false, true⟩,
    ⟨60817408000, [], false, true⟩,
    ⟨62914560000, [1, 2, 3, 4], false, true⟩,
    ⟨65011712000, [], false, true⟩,
    ⟨67108864000, [1, 2, 3, 4], false, true⟩,
    ⟨69206016000, [1, 2], false, true⟩,
    ⟨71303168000, [1, 2, 3], false, true⟩,
    ⟨73400320000, [], false, true⟩,
    ⟨75497472000, [], false, true⟩,
    ⟨77594624000, [1, 2], false, true⟩,
    ⟨79691776000, [1, 2, 3], false, true⟩,
    ⟨81788928000, [1, 2, 3], false, true⟩,
    ⟨83886080000, [], false, true⟩,
    ⟨85983232000, [], false, true⟩,
    ⟨88080384000, [1, 2], false, true⟩]
  citas := [
    ⟨0, 8388608000, some 1, false⟩,
    ⟨3, 8388608000, none, false⟩,
    ⟨9, 8388608000, some 1, false⟩,
    ⟨11, 8388608000, some 5, false⟩,
    ⟨13, 8388608000, some 1, false⟩,
    ⟨22, 8388608000, some 5, false⟩,
    ⟨26, 8388608000, some 1, false⟩,
    ⟨33, 8388608000, some 5, false⟩,
    ⟨35, 8388608000, some 5, false⟩,
    ⟨37, 8388608000, some 5, false⟩,
    ⟨39, 8388608000, none, false⟩,
    ⟨1, 12582912000, none, false⟩,
    ⟨2, 12582912000, none, false⟩,
    ⟨4, 12582912000, none, false⟩,
    ⟨5, 12582912000, none, false⟩,
    ⟨6, 23068672000, some 3, false⟩,
    ⟨7, 25165824000, none, false⟩,
    ⟨8, 25165824000, none, false⟩,
    ⟨24, 44040192000, none, false⟩,
    ⟨32, 48234496000, none, false⟩,
    ⟨17, 50331648000, some 1, false⟩,
    ⟨25, 50331648000, some 1, false⟩,
    ⟨30, 50331648000, some 1, false⟩,
    ⟨31, 54525952000, none, false⟩,
    ⟨15, 56623104000, some 1, false⟩,
    ⟨16, 56623104000, some 2, false⟩,
    ⟨18, 56623104000, some 1, false⟩,
    ⟨19, 56623104000, some 2, false⟩,
    ⟨20, 56623104000, some 1, false⟩,
    ⟨21, 56623104000, some 2, false⟩,
    ⟨29, 56623104000, none, false⟩,
    ⟨34, 58720256000, none, false⟩,
    ⟨10, 69206016000, none, false⟩,
    ⟨28, 69206016000, none, false⟩,
    ⟨14, 71303168000, none, false⟩,
    ⟨27, 71303168000, some 1, false⟩,
    ⟨12, 75497472000, none, false⟩,
    ⟨23, 77594624000, none, false⟩,
    ⟨36, 79691776000, none, false⟩,
    ⟨38, 79691776000, none, false⟩]

/-- Reglament, del 20 de febrer del 2019, relatiu a la identificació, el registre, les normes zoosanitàries i el moviment no comercial dels animals de companyia (Text refós sense caràcter oficial)

40 remisiones internas, 0 no resuelven. -/
theorem «R20190220C».remisiones : bienFormada «R20190220C» = true ∧ fallos «R20190220C» = [] := by
  decide +kernel

end AdLaw.Normas
