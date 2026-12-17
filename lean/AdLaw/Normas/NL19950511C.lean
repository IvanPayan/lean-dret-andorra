import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei de marques, de l'11 de maig de 1995 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-16) -/
def «L19950511C» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [], false, true⟩,
    ⟨52428800000, [], false, true⟩,
    ⟨54525952000, [1, 2], false, true⟩,
    ⟨56623104000, [1], false, true⟩,
    ⟨58720256000, [], false, true⟩,
    ⟨60817408000, [], false, true⟩,
    ⟨62914560000, [], false, true⟩,
    ⟨65011712000, [], false, true⟩,
    ⟨67108864000, [], false, true⟩,
    ⟨69206016000, [], false, true⟩,
    ⟨71303168000, [], false, true⟩,
    ⟨73400320000, [], true, true⟩,
    ⟨75497472000, [], false, true⟩,
    ⟨77594624000, [], false, true⟩,
    ⟨79691776000, [], false, true⟩,
    ⟨79691776064, [1, 2, 3], false, true⟩,
    ⟨79691776128, [1, 2, 3, 4], false, true⟩,
    ⟨79691776192, [1, 2], false, true⟩,
    ⟨79691776256, [], false, true⟩,
    ⟨81788928000, [], false, true⟩,
    ⟨83886080000, [], false, true⟩,
    ⟨85983232000, [], false, true⟩,
    ⟨88080384000, [], false, true⟩]
  citas := [
    ⟨12, 2097152000, none, false⟩,
    ⟨13, 4194304000, none, false⟩,
    ⟨24, 4194304000, some 1, false⟩,
    ⟨30, 4194304000, some 1, false⟩,
    ⟨31, 4194304000, none, false⟩,
    ⟨15, 6291456000, none, false⟩,
    ⟨16, 6291456000, none, false⟩,
    ⟨17, 6291456000, none, false⟩,
    ⟨40, 6291456000, none, false⟩,
    ⟨34, 8388608000, some 1, false⟩,
    ⟨14, 10485760000, none, false⟩,
    ⟨18, 10485760000, none, false⟩,
    ⟨0, 12582912000, none, false⟩,
    ⟨4, 12582912000, none, false⟩,
    ⟨5, 12582912000, none, false⟩,
    ⟨1, 14680064000, none, false⟩,
    ⟨6, 14680064000, none, false⟩,
    ⟨33, 16777216000, some 1, false⟩,
    ⟨3, 18874368000, none, false⟩,
    ⟨8, 18874368000, some 2, false⟩,
    ⟨9, 18874368000, some 2, false⟩,
    ⟨7, 20971520000, some 2, false⟩,
    ⟨10, 20971520000, some 2, false⟩,
    ⟨11, 20971520000, some 2, false⟩,
    ⟨35, 23068672000, none, false⟩,
    ⟨37, 23068672000, none, false⟩,
    ⟨36, 25165824000, none, false⟩,
    ⟨38, 25165824000, none, false⟩,
    ⟨39, 25165824000, none, false⟩,
    ⟨19, 27262976000, some 3, false⟩,
    ⟨20, 29360128000, some 2, false⟩,
    ⟨23, 29360128000, some 2, false⟩,
    ⟨22, 33554432000, some 1, false⟩,
    ⟨25, 39845888000, none, false⟩,
    ⟨26, 41943040000, none, false⟩,
    ⟨2, 54525952000, some 2, false⟩,
    ⟨29, 56623104000, none, false⟩,
    ⟨32, 56623104000, some 1, false⟩,
    ⟨21, 60817408000, none, false⟩,
    ⟨27, 77594624000, none, false⟩,
    ⟨28, 79691776000, none, false⟩,
    ⟨41, 83886080000, none, false⟩]

/-- Llei de marques, de l'11 de maig de 1995 (Text refós sense caràcter oficial)

42 remisiones internas, 0 no resuelven. -/
theorem «L19950511C».remisiones : bienFormada «L19950511C» = true ∧ fallos «L19950511C» = [] := by
  decide +kernel

end AdLaw.Normas
