import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 10/2013, del 23 de maig, de l’Autoritat Financera Andorrana (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2013010» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨6291456064, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨8388608064, [], false, true⟩,
    ⟨8388608128, [], false, true⟩,
    ⟨8388608192, [1, 2, 3], false, true⟩,
    ⟨8388608256, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4, 6, 7], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨39845888064, [], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨41943040064, [], false, true⟩,
    ⟨41943040128, [], false, true⟩,
    ⟨44040192000, [1, 2, 3], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨48234496000, [1, 2, 3, 4], false, true⟩,
    ⟨50331648000, [1, 2, 3], false, true⟩,
    ⟨52428800000, [], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4], false, true⟩,
    ⟨56623104000, [1, 2], false, true⟩,
    ⟨58720256000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨58720256064, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨60817408000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨62914560000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨65011712000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨65011712064, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨67108864000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨67108864064, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨69206016000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨71303168000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨73400320000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨73400320064, [], true, true⟩,
    ⟨75497472000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨77594624000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨79691776000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨81788928000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨83886080000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨85983232000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨88080384000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨90177536000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨92274688000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨94371840000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨94371840064, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨96468992000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨98566144000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨100663296000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨102760448000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨104857600000, [1, 2], false, true⟩,
    ⟨106954752000, [1, 2, 3], false, true⟩,
    ⟨109051904000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨111149056000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨113246208000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨113246208064, [1, 2, 3, 4], false, true⟩,
    ⟨115343360000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨117440512000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨119537664000, [1, 2, 3, 4], false, true⟩,
    ⟨121634816000, [1, 2, 3, 4, 5, 6], false, true⟩]
  citas := [
    ⟨1, 6291456000, none, false⟩,
    ⟨2, 8388608000, none, false⟩,
    ⟨5, 8388608000, some 5, true⟩,
    ⟨6, 8388608000, none, false⟩,
    ⟨8, 8388608000, none, false⟩,
    ⟨4, 29360128000, none, false⟩,
    ⟨0, 41943040000, none, false⟩,
    ⟨3, 41943040000, none, false⟩,
    ⟨7, 41943040000, none, false⟩,
    ⟨9, 67108864000, none, false⟩]

/-- Llei 10/2013, del 23 de maig, de l’Autoritat Financera Andorrana (Text refós sense caràcter oficial)

10 remisiones internas, 0 no resuelven. -/
theorem «L2013010».remisiones : bienFormada «L2013010» = true ∧ fallos «L2013010» = [] := by
  decide +kernel

end AdLaw.Normas
