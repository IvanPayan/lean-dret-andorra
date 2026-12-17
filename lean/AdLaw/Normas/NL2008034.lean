import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 34/2008, del 18 de desembre, de la seguretat i la salut en el treball (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2008034» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨35651584000, [1, 2], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨41943040000, [1, 2, 3], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [1, 2], false, true⟩,
    ⟨48234496000, [1, 2, 3], false, true⟩,
    ⟨50331648000, [1, 2], false, true⟩,
    ⟨52428800000, [1, 2, 3], false, true⟩,
    ⟨54525952000, [1, 2], false, true⟩,
    ⟨56623104000, [1, 2], false, true⟩,
    ⟨58720256000, [1, 2, 3, 4], false, true⟩,
    ⟨60817408000, [1, 2], false, true⟩,
    ⟨62914560000, [1, 2], false, true⟩,
    ⟨65011712000, [1, 2, 3], false, true⟩,
    ⟨67108864000, [1, 2, 3], false, true⟩,
    ⟨69206016000, [1, 2], false, true⟩,
    ⟨71303168000, [], false, true⟩,
    ⟨73400320000, [], false, true⟩,
    ⟨75497472000, [1, 2, 3], false, true⟩,
    ⟨77594624000, [1, 2, 3, 4], false, true⟩,
    ⟨79691776000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18], false, true⟩,
    ⟨81788928000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13], false, true⟩,
    ⟨83886080000, [], false, true⟩,
    ⟨85983232000, [1, 2, 3, 4], false, true⟩,
    ⟨88080384000, [], false, true⟩,
    ⟨90177536000, [1, 2], false, true⟩,
    ⟨92274688000, [1, 2], false, true⟩,
    ⟨94371840000, [], false, true⟩,
    ⟨96468992000, [], false, true⟩,
    ⟨98566144000, [], false, true⟩]
  citas := [
    ⟨14, 2097152000, none, false⟩,
    ⟨6, 8388608000, none, false⟩,
    ⟨17, 16777216000, none, false⟩,
    ⟨0, 20971520000, some 1, false⟩,
    ⟨1, 20971520000, some 2, false⟩,
    ⟨2, 20971520000, some 3, false⟩,
    ⟨3, 20971520000, some 1, false⟩,
    ⟨4, 20971520000, some 2, false⟩,
    ⟨5, 20971520000, some 3, false⟩,
    ⟨18, 27262976000, none, false⟩,
    ⟨10, 29360128000, none, false⟩,
    ⟨19, 29360128000, none, false⟩,
    ⟨20, 31457280000, none, false⟩,
    ⟨21, 33554432000, none, false⟩,
    ⟨22, 35651584000, none, false⟩,
    ⟨23, 37748736000, none, false⟩,
    ⟨24, 39845888000, none, false⟩,
    ⟨8, 41943040000, some 2, false⟩,
    ⟨11, 41943040000, some 1, false⟩,
    ⟨16, 41943040000, none, false⟩,
    ⟨25, 41943040000, none, false⟩,
    ⟨9, 44040192000, none, false⟩,
    ⟨12, 44040192000, none, false⟩,
    ⟨15, 44040192000, none, false⟩,
    ⟨26, 44040192000, none, false⟩,
    ⟨27, 46137344000, none, false⟩,
    ⟨28, 48234496000, none, false⟩,
    ⟨29, 50331648000, none, false⟩,
    ⟨30, 52428800000, none, false⟩,
    ⟨7, 54525952000, some 1, false⟩,
    ⟨31, 54525952000, none, false⟩,
    ⟨32, 56623104000, none, false⟩,
    ⟨13, 58720256000, none, false⟩,
    ⟨33, 58720256000, none, false⟩]

/-- Llei 34/2008, del 18 de desembre, de la seguretat i la salut en el treball

34 remisiones internas, 0 no resuelven. -/
theorem «L2008034».remisiones : bienFormada «L2008034» = true ∧ fallos «L2008034» = [] := by
  decide +kernel

end AdLaw.Normas
