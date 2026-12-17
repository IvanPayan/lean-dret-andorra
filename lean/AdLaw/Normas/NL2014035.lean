import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 35/2014, del 27 de novembre, de serveis de confiança electrònica (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2014035» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨10485760064, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064064, [1, 2, 3, 4, 5], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [1, 2, 3], false, true⟩,
    ⟨29360128000, [1, 2], false, true⟩,
    ⟨31457280000, [1, 2], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [1, 2], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩,
    ⟨39845888000, [1, 2], false, true⟩,
    ⟨41943040000, [1, 2], false, true⟩,
    ⟨44040192000, [1, 2], false, true⟩,
    ⟨44040192064, [1, 2, 3, 4, 5], false, true⟩,
    ⟨44040192128, [1, 2, 3, 4], false, true⟩,
    ⟨44040192192, [1, 2], false, true⟩,
    ⟨44040192256, [1, 2], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4], false, true⟩,
    ⟨48234496000, [1, 2, 3, 4], false, true⟩,
    ⟨50331648000, [1, 2], false, true⟩,
    ⟨52428800000, [1, 2], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨56623104000, [1, 2, 3, 4], false, true⟩,
    ⟨58720256000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨60817408000, [1, 2], false, true⟩,
    ⟨62914560000, [1, 2], false, true⟩,
    ⟨65011712000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨67108864000, [1, 2, 3, 4], false, true⟩,
    ⟨69206016000, [1, 2, 3, 4], false, true⟩,
    ⟨71303168000, [1, 2, 3], false, true⟩,
    ⟨73400320000, [1, 2, 3], false, true⟩,
    ⟨75497472000, [1, 2, 3], false, true⟩,
    ⟨77594624000, [1, 2, 3], false, true⟩,
    ⟨79691776000, [], false, true⟩,
    ⟨81788928000, [1, 2, 3, 4], false, true⟩,
    ⟨83886080000, [1, 2, 3], false, true⟩,
    ⟨85983232000, [1, 2, 3], false, true⟩,
    ⟨88080384000, [], false, true⟩,
    ⟨90177536000, [], false, true⟩,
    ⟨92274688000, [1, 2], false, true⟩]
  citas := [
    ⟨7, 6291456000, some 36, false⟩,
    ⟨8, 6291456000, some 28, false⟩,
    ⟨1, 12582912000, none, false⟩,
    ⟨5, 12582912000, none, false⟩,
    ⟨0, 16777216000, none, false⟩,
    ⟨6, 16777216000, none, false⟩,
    ⟨12, 16777216000, none, false⟩,
    ⟨2, 20971520000, none, false⟩,
    ⟨4, 20971520000, none, false⟩,
    ⟨9, 29360128000, none, false⟩,
    ⟨14, 29360128000, none, false⟩,
    ⟨15, 31457280000, none, false⟩,
    ⟨3, 37748736000, none, false⟩,
    ⟨18, 54525952000, some 1, false⟩,
    ⟨19, 54525952000, some 1, false⟩,
    ⟨31, 54525952000, none, false⟩,
    ⟨36, 54525952000, none, false⟩,
    ⟨37, 54525952000, none, false⟩,
    ⟨20, 56623104000, some 2, false⟩,
    ⟨32, 56623104000, none, false⟩,
    ⟨11, 58720256000, none, false⟩,
    ⟨33, 60817408000, none, false⟩,
    ⟨34, 62914560000, none, false⟩,
    ⟨35, 65011712000, none, false⟩,
    ⟨10, 69206016000, some 2, false⟩,
    ⟨21, 69206016000, some 1, false⟩,
    ⟨22, 69206016000, some 1, false⟩,
    ⟨23, 69206016000, some 1, false⟩,
    ⟨24, 69206016000, some 1, false⟩,
    ⟨25, 69206016000, some 1, false⟩,
    ⟨26, 69206016000, some 1, false⟩,
    ⟨27, 69206016000, some 1, false⟩,
    ⟨29, 69206016000, some 1, false⟩,
    ⟨13, 73400320000, none, false⟩,
    ⟨28, 73400320000, none, false⟩,
    ⟨30, 77594624000, none, false⟩,
    ⟨38, 81788928000, none, false⟩,
    ⟨16, 85983232000, some 1, false⟩,
    ⟨17, 90177536000, none, false⟩]

/-- Llei 35/2014, del 27 de novembre, de serveis de confiança electrònica (Text refós sense caràcter oficial)

39 remisiones internas, 0 no resuelven. -/
theorem «L2014035».remisiones : bienFormada «L2014035» = true ∧ fallos «L2014035» = [] := by
  decide +kernel

end AdLaw.Normas
