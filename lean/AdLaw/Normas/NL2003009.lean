import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 9/2003, del 12 de juny, del patrimoni cultural d’Andorra (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2003009» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [1, 2, 3], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨41943040000, [1, 2, 3], false, true⟩,
    ⟨44040192000, [1, 2], false, true⟩,
    ⟨46137344000, [], false, true⟩,
    ⟨48234496000, [1, 2], false, true⟩,
    ⟨50331648000, [1, 2], false, true⟩,
    ⟨52428800000, [], false, true⟩,
    ⟨54525952000, [1, 2, 3], false, true⟩,
    ⟨56623104000, [1, 2, 3], false, true⟩,
    ⟨58720256000, [1, 2], false, true⟩,
    ⟨60817408000, [], false, true⟩,
    ⟨62914560000, [1, 2], false, true⟩,
    ⟨65011712000, [1, 2, 3], false, true⟩,
    ⟨67108864000, [1, 2, 3, 4], false, true⟩,
    ⟨69206016000, [1, 2, 3], false, true⟩,
    ⟨71303168000, [], false, true⟩,
    ⟨73400320000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨75497472000, [], false, true⟩,
    ⟨77594624000, [1, 2], false, true⟩,
    ⟨79691776000, [1, 2, 3], false, true⟩,
    ⟨81788928000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨83886080000, [1, 2, 3, 4], false, true⟩,
    ⟨85983232000, [1, 2, 3], false, true⟩,
    ⟨88080384000, [], false, true⟩,
    ⟨90177536000, [1, 2], false, true⟩]
  citas := [
    ⟨22, 2097152000, some 4, false⟩,
    ⟨29, 4194304000, none, false⟩,
    ⟨16, 6291456000, some 1, false⟩,
    ⟨5, 14680064000, some 2, false⟩,
    ⟨19, 14680064000, none, false⟩,
    ⟨6, 16777216000, none, false⟩,
    ⟨21, 20971520000, some 1, false⟩,
    ⟨9, 23068672000, none, false⟩,
    ⟨27, 23068672000, none, true⟩,
    ⟨10, 25165824000, some 2, false⟩,
    ⟨11, 25165824000, some 1, false⟩,
    ⟨12, 25165824000, some 3, false⟩,
    ⟨13, 25165824000, some 4, false⟩,
    ⟨0, 29360128000, none, false⟩,
    ⟨15, 29360128000, some 3, false⟩,
    ⟨23, 29360128000, none, false⟩,
    ⟨1, 31457280000, none, false⟩,
    ⟨7, 33554432000, some 1, false⟩,
    ⟨14, 33554432000, none, false⟩,
    ⟨24, 37748736000, none, false⟩,
    ⟨28, 37748736000, none, false⟩,
    ⟨2, 39845888000, none, false⟩,
    ⟨3, 41943040000, none, false⟩,
    ⟨17, 44040192000, none, false⟩,
    ⟨20, 44040192000, none, false⟩,
    ⟨4, 46137344000, none, false⟩,
    ⟨8, 50331648000, some 1, false⟩,
    ⟨18, 62914560000, some 2, false⟩,
    ⟨25, 81788928000, none, false⟩,
    ⟨26, 81788928000, some 5, false⟩]

/-- Llei 9/2003, del 12 de juny, del patrimoni cultural d’Andorra (Text refós sense caràcter oficial)

30 remisiones internas, 0 no resuelven. -/
theorem «L2003009».remisiones : bienFormada «L2003009» = true ∧ fallos «L2003009» = [] := by
  decide +kernel

end AdLaw.Normas
