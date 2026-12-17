import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 43/2022, del 12 de desembre, de text consolidat qualificada de partits polítics i finançament electoral (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2022043» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [1, 2], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [1, 2, 3], false, true⟩,
    ⟨35651584000, [1, 2], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨44040192000, [1, 2], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4], false, true⟩,
    ⟨48234496000, [1, 2, 3], false, true⟩,
    ⟨50331648000, [1, 2, 3], false, true⟩,
    ⟨52428800000, [1, 2, 3], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14], false, true⟩,
    ⟨56623104000, [1, 2, 3], false, true⟩,
    ⟨58720256000, [], false, true⟩,
    ⟨60817408000, [], false, true⟩,
    ⟨62914560000, [], false, true⟩,
    ⟨65011712000, [], false, true⟩,
    ⟨67108864000, [1, 2, 3], false, true⟩,
    ⟨69206016000, [1, 2], false, true⟩,
    ⟨71303168000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨73400320000, [1, 2, 3], false, true⟩,
    ⟨75497472000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], false, true⟩,
    ⟨77594624000, [1, 2, 3, 4], false, true⟩,
    ⟨79691776000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨81788928000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨83886080000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨85983232000, [], false, true⟩,
    ⟨88080384000, [1, 2, 3], false, true⟩,
    ⟨90177536000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13], false, true⟩,
    ⟨92274688000, [], false, true⟩,
    ⟨94371840000, [1, 2, 3], false, true⟩,
    ⟨96468992000, [1, 2, 3], false, true⟩,
    ⟨98566144000, [1, 2], false, true⟩,
    ⟨100663296000, [1, 2], false, true⟩,
    ⟨102760448000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨104857600000, [1, 2, 3, 4, 5, 6], false, true⟩]
  citas := [
    ⟨0, 4194304000, some 2, false⟩,
    ⟨2, 10485760000, none, false⟩,
    ⟨6, 12582912000, none, false⟩,
    ⟨1, 14680064000, none, false⟩,
    ⟨5, 14680064000, none, false⟩,
    ⟨7, 14680064000, none, false⟩,
    ⟨8, 16777216000, some 3, false⟩,
    ⟨9, 16777216000, some 3, false⟩,
    ⟨10, 16777216000, some 3, false⟩,
    ⟨11, 16777216000, some 3, false⟩,
    ⟨13, 23068672000, none, false⟩,
    ⟨14, 27262976000, none, false⟩,
    ⟨3, 29360128000, none, false⟩,
    ⟨4, 31457280000, none, false⟩,
    ⟨17, 37748736000, some 1, false⟩,
    ⟨15, 39845888000, some 1, false⟩,
    ⟨16, 39845888000, some 1, false⟩,
    ⟨12, 41943040000, none, false⟩,
    ⟨24, 48234496000, some 3, false⟩,
    ⟨40, 48234496000, some 3, false⟩,
    ⟨18, 54525952000, none, false⟩,
    ⟨41, 54525952000, none, false⟩,
    ⟨38, 67108864000, none, false⟩,
    ⟨42, 67108864000, none, false⟩,
    ⟨21, 77594624000, none, false⟩,
    ⟨25, 77594624000, some 1, false⟩,
    ⟨26, 77594624000, some 1, false⟩,
    ⟨27, 77594624000, some 1, false⟩,
    ⟨28, 77594624000, none, false⟩,
    ⟨29, 77594624000, some 2, false⟩,
    ⟨34, 77594624000, none, false⟩,
    ⟨36, 77594624000, none, false⟩,
    ⟨32, 79691776000, some 3, false⟩,
    ⟨35, 79691776000, none, false⟩,
    ⟨37, 79691776000, some 3, false⟩,
    ⟨43, 79691776000, none, false⟩,
    ⟨22, 81788928000, none, false⟩,
    ⟨33, 81788928000, none, false⟩,
    ⟨30, 85983232000, none, false⟩,
    ⟨23, 90177536000, some 3, false⟩,
    ⟨31, 90177536000, none, false⟩,
    ⟨44, 90177536000, none, false⟩,
    ⟨19, 92274688000, none, false⟩,
    ⟨20, 94371840000, none, false⟩,
    ⟨39, 94371840000, none, false⟩,
    ⟨45, 94371840000, none, false⟩]

/-- Llei 43/2022, del 12 de desembre, de text consolidat qualificada de partits polítics i finançament electoral

46 remisiones internas, 0 no resuelven. -/
theorem «L2022043».remisiones : bienFormada «L2022043» = true ∧ fallos «L2022043» = [] := by
  decide +kernel

end AdLaw.Normas
