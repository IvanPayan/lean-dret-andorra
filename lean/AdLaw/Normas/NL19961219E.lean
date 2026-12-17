import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei general de les finances públiques, del 19 de desembre de 1996 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-16) -/
def «L19961219E» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [1, 2], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨41943040000, [1, 2, 3], false, true⟩,
    ⟨44040192000, [1, 2], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨48234496000, [1, 2, 3, 4], false, true⟩,
    ⟨50331648000, [1, 2, 3], false, true⟩,
    ⟨52428800000, [], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨56623104000, [], false, true⟩,
    ⟨58720256000, [1, 2, 3], false, true⟩,
    ⟨60817408000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨62914560000, [], false, true⟩,
    ⟨65011712000, [1, 2, 3, 4], false, true⟩,
    ⟨67108864000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨69206016000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨71303168000, [1, 2], false, true⟩,
    ⟨73400320000, [], false, true⟩,
    ⟨75497472000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨77594624000, [1, 2, 3, 4], false, true⟩,
    ⟨79691776000, [1, 2], false, true⟩,
    ⟨81788928000, [1, 2], false, true⟩,
    ⟨83886080000, [], false, true⟩,
    ⟨85983232000, [1, 2, 3], false, true⟩,
    ⟨88080384000, [], false, true⟩,
    ⟨90177536000, [1, 2, 3], false, true⟩,
    ⟨92274688000, [1, 2, 3, 4], false, true⟩,
    ⟨94371840000, [1, 2], false, true⟩,
    ⟨96468992000, [], false, true⟩,
    ⟨98566144000, [1, 2], false, true⟩,
    ⟨100663296000, [1, 2], false, true⟩,
    ⟨102760448000, [], false, true⟩,
    ⟨104857600000, [1, 2], false, true⟩,
    ⟨106954752000, [], false, true⟩,
    ⟨109051904000, [1, 2], false, true⟩,
    ⟨111149056000, [1, 2], false, true⟩,
    ⟨113246208000, [], false, true⟩,
    ⟨115343360000, [1, 2], false, true⟩,
    ⟨117440512000, [1, 2, 3, 4], false, true⟩,
    ⟨119537664000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨121634816000, [], false, true⟩,
    ⟨123731968000, [1, 2], false, true⟩,
    ⟨125829120000, [1, 2], false, true⟩]
  citas := [
    ⟨16, 4194304000, none, false⟩,
    ⟨20, 29360128000, none, true⟩,
    ⟨22, 29360128000, none, false⟩,
    ⟨2, 31457280000, some 4, false⟩,
    ⟨17, 31457280000, some 4, true⟩,
    ⟨21, 31457280000, some 4, true⟩,
    ⟨23, 31457280000, some 4, false⟩,
    ⟨6, 33554432000, none, false⟩,
    ⟨28, 37748736000, none, true⟩,
    ⟨1, 46137344000, none, false⟩,
    ⟨4, 48234496000, none, false⟩,
    ⟨7, 48234496000, none, false⟩,
    ⟨9, 48234496000, none, false⟩,
    ⟨11, 48234496000, some 4, false⟩,
    ⟨13, 48234496000, none, false⟩,
    ⟨8, 50331648000, none, false⟩,
    ⟨10, 50331648000, none, false⟩,
    ⟨12, 50331648000, some 3, false⟩,
    ⟨14, 54525952000, none, false⟩,
    ⟨3, 58720256000, none, false⟩,
    ⟨5, 58720256000, none, false⟩,
    ⟨18, 65011712000, some 2, false⟩,
    ⟨19, 65011712000, some 3, false⟩,
    ⟨24, 75497472000, none, false⟩,
    ⟨25, 79691776000, none, false⟩,
    ⟨0, 81788928000, none, false⟩,
    ⟨26, 81788928000, none, false⟩,
    ⟨15, 92274688000, some 4, false⟩,
    ⟨27, 92274688000, some 2, false⟩]

/-- Llei general de les finances públiques, del 19 de desembre de 1996 (Text refós sense caràcter oficial)

29 remisiones internas, 0 no resuelven. -/
theorem «L19961219E».remisiones : bienFormada «L19961219E» = true ∧ fallos «L19961219E» = [] := by
  decide +kernel

end AdLaw.Normas
