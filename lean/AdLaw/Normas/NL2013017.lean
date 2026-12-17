import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 17/2013, del 10 d’octubre, sobre la introducció de l’euro en el marc de l’Acord Monetari signat entre el Principat d’Andorra i la Unió Europea (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2013017» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨37748736000, [1, 2, 3], false, true⟩,
    ⟨39845888000, [1, 2], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4], false, true⟩,
    ⟨44040192000, [1, 2], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4], false, true⟩,
    ⟨48234496000, [1, 2], false, true⟩,
    ⟨50331648000, [1, 2, 3], false, true⟩,
    ⟨52428800000, [], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨56623104000, [], false, true⟩,
    ⟨58720256000, [1, 2], false, true⟩,
    ⟨60817408000, [1, 2], false, true⟩,
    ⟨62914560000, [1, 2], false, true⟩,
    ⟨65011712000, [1, 2], false, true⟩,
    ⟨67108864000, [1, 2, 3, 4], false, true⟩,
    ⟨69206016000, [1, 2, 3], false, true⟩,
    ⟨71303168000, [], false, true⟩,
    ⟨73400320000, [1, 2, 3], false, true⟩,
    ⟨75497472000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨77594624000, [1, 2], false, true⟩,
    ⟨79691776000, [1, 2], false, true⟩,
    ⟨81788928000, [], false, true⟩,
    ⟨83886080000, [1, 2, 3], false, true⟩,
    ⟨85983232000, [1, 2, 3], false, true⟩,
    ⟨88080384000, [1, 2, 3, 4], false, true⟩,
    ⟨90177536000, [], false, true⟩,
    ⟨92274688000, [1, 2, 3, 4], false, true⟩,
    ⟨94371840000, [1, 2, 3], false, true⟩,
    ⟨96468992000, [], false, true⟩,
    ⟨98566144000, [], false, true⟩,
    ⟨100663296000, [1, 2], false, true⟩,
    ⟨102760448000, [1, 2, 3], false, true⟩,
    ⟨104857600000, [], false, true⟩,
    ⟨106954752000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨109051904000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨111149056000, [1, 2], false, true⟩,
    ⟨113246208000, [1, 2, 3], false, true⟩,
    ⟨115343360000, [1, 2, 3], false, true⟩,
    ⟨117440512000, [1, 2], false, true⟩,
    ⟨119537664000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨121634816000, [1, 2], false, true⟩,
    ⟨123731968000, [1, 2, 3, 4], false, true⟩,
    ⟨125829120000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨8, 4194304000, none, false⟩,
    ⟨20, 4194304000, none, false⟩,
    ⟨2, 8388608000, none, false⟩,
    ⟨1, 10485760000, none, false⟩,
    ⟨0, 12582912000, none, false⟩,
    ⟨5, 37748736000, none, false⟩,
    ⟨6, 39845888000, none, false⟩,
    ⟨13, 39845888000, some 1, false⟩,
    ⟨27, 39845888000, none, false⟩,
    ⟨10, 44040192000, none, false⟩,
    ⟨12, 44040192000, none, false⟩,
    ⟨11, 46137344000, none, false⟩,
    ⟨7, 48234496000, none, false⟩,
    ⟨14, 48234496000, none, false⟩,
    ⟨32, 48234496000, none, false⟩,
    ⟨34, 48234496000, none, false⟩,
    ⟨36, 50331648000, none, false⟩,
    ⟨26, 62914560000, none, false⟩,
    ⟨16, 65011712000, none, false⟩,
    ⟨15, 67108864000, some 2, false⟩,
    ⟨17, 67108864000, some 2, false⟩,
    ⟨33, 69206016000, none, false⟩,
    ⟨35, 69206016000, none, false⟩,
    ⟨37, 71303168000, none, false⟩,
    ⟨9, 73400320000, none, false⟩,
    ⟨28, 73400320000, none, false⟩,
    ⟨29, 75497472000, none, false⟩,
    ⟨38, 75497472000, none, false⟩,
    ⟨21, 77594624000, some 1, false⟩,
    ⟨18, 79691776000, none, false⟩,
    ⟨19, 81788928000, none, false⟩,
    ⟨30, 83886080000, none, false⟩,
    ⟨31, 85983232000, none, false⟩,
    ⟨39, 85983232000, none, false⟩,
    ⟨22, 88080384000, none, false⟩,
    ⟨3, 92274688000, some 2, false⟩,
    ⟨4, 92274688000, some 3, false⟩,
    ⟨23, 98566144000, none, false⟩,
    ⟨24, 100663296000, none, false⟩,
    ⟨25, 102760448000, none, false⟩,
    ⟨40, 117440512000, none, false⟩]

/-- Llei 17/2013, del 10 d’octubre, sobre la introducció de l’euro en el marc de l’Acord Monetari signat entre el Principat d’Andorra i la Unió Europea (Text refós sense caràcter oficial)

41 remisiones internas, 0 no resuelven. -/
theorem «L2013017».remisiones : bienFormada «L2013017» = true ∧ fallos «L2013017» = [] := by
  decide +kernel

end AdLaw.Normas
