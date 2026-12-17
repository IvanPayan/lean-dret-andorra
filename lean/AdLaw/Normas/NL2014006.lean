import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 6/2014, del 24 d’abril, de serveis socials i sociosanitaris (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2014006» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4], false, true⟩,
    ⟨37748736000, [1, 2, 3], false, true⟩,
    ⟨39845888000, [1, 2, 3], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4], false, true⟩,
    ⟨44040192000, [1, 2], false, true⟩,
    ⟨46137344000, [1, 2, 3], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [], false, true⟩,
    ⟨52428800000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨56623104000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨58720256000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], false, true⟩,
    ⟨60817408000, [], false, true⟩,
    ⟨62914560000, [1, 2, 3], false, true⟩,
    ⟨65011712000, [1, 2], false, true⟩,
    ⟨67108864000, [1, 2, 3], false, true⟩,
    ⟨69206016000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨71303168000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨73400320000, [], false, true⟩,
    ⟨75497472000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨77594624000, [], false, true⟩,
    ⟨79691776000, [1, 2], false, true⟩,
    ⟨81788928000, [1, 2], false, true⟩,
    ⟨83886080000, [], false, true⟩,
    ⟨85983232000, [], false, true⟩,
    ⟨88080384000, [], false, true⟩,
    ⟨90177536000, [], false, true⟩,
    ⟨92274688000, [], false, true⟩,
    ⟨94371840000, [], false, true⟩,
    ⟨96468992000, [], false, true⟩,
    ⟨98566144000, [], false, true⟩,
    ⟨100663296000, [], false, true⟩,
    ⟨102760448000, [], false, true⟩,
    ⟨104857600000, [], false, true⟩,
    ⟨106954752000, [], false, true⟩,
    ⟨109051904000, [], false, true⟩,
    ⟨111149056000, [1, 2, 3], false, true⟩,
    ⟨113246208000, [], false, true⟩,
    ⟨115343360000, [], false, true⟩,
    ⟨117440512000, [], false, true⟩,
    ⟨119537664000, [1, 2, 3], false, true⟩,
    ⟨121634816000, [1, 2], false, true⟩,
    ⟨123731968000, [], false, true⟩,
    ⟨125829120000, [], false, true⟩,
    ⟨127926272000, [1, 2], false, true⟩,
    ⟨130023424000, [1, 2, 3, 4], false, true⟩,
    ⟨132120576000, [1, 2], false, true⟩,
    ⟨134217728000, [], false, true⟩,
    ⟨136314880000, [], false, true⟩,
    ⟨138412032000, [], false, true⟩,
    ⟨140509184000, [], false, true⟩,
    ⟨142606336000, [1, 2, 3, 4], false, true⟩,
    ⟨144703488000, [1, 2], false, true⟩,
    ⟨146800640000, [], false, true⟩,
    ⟨148897792000, [], false, true⟩,
    ⟨150994944000, [], false, true⟩]
  citas := [
    ⟨3, 4194304000, none, false⟩,
    ⟨4, 10485760000, none, false⟩,
    ⟨8, 10485760000, none, false⟩,
    ⟨11, 10485760000, none, false⟩,
    ⟨14, 10485760000, none, false⟩,
    ⟨28, 10485760000, some 1, false⟩,
    ⟨17, 33554432000, some 2, false⟩,
    ⟨18, 44040192000, none, false⟩,
    ⟨19, 46137344000, none, false⟩,
    ⟨7, 52428800000, some 2, false⟩,
    ⟨30, 52428800000, none, false⟩,
    ⟨15, 54525952000, some 2, false⟩,
    ⟨31, 54525952000, none, false⟩,
    ⟨32, 56623104000, none, false⟩,
    ⟨1, 58720256000, some 2, false⟩,
    ⟨2, 58720256000, some 2, false⟩,
    ⟨26, 62914560000, none, false⟩,
    ⟨0, 65011712000, some 1, false⟩,
    ⟨5, 65011712000, none, false⟩,
    ⟨12, 65011712000, none, false⟩,
    ⟨6, 67108864000, none, false⟩,
    ⟨13, 67108864000, none, false⟩,
    ⟨24, 69206016000, none, false⟩,
    ⟨20, 75497472000, none, false⟩,
    ⟨21, 81788928000, none, false⟩,
    ⟨25, 81788928000, none, false⟩,
    ⟨27, 81788928000, some 2, false⟩,
    ⟨16, 88080384000, none, false⟩,
    ⟨23, 88080384000, none, false⟩,
    ⟨29, 96468992000, none, false⟩,
    ⟨22, 104857600000, none, false⟩,
    ⟨9, 130023424000, none, false⟩,
    ⟨10, 132120576000, none, false⟩]

/-- Llei 6/2014, del 24 d’abril, de serveis socials i sociosanitaris (Text refós sense caràcter oficial)

33 remisiones internas, 0 no resuelven. -/
theorem «L2014006».remisiones : bienFormada «L2014006» = true ∧ fallos «L2014006» = [] := by
  decide +kernel

end AdLaw.Normas
