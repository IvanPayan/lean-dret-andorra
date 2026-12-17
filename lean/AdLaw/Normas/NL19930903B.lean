import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei d’expropiació, del 3 de setembre de 1993 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-16) -/
def «L19930903B» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4], false, true⟩,
    ⟨44040192000, [1, 2, 3, 4], false, true⟩,
    ⟨46137344000, [1, 2, 3], false, true⟩,
    ⟨48234496000, [1, 2, 3, 4], false, true⟩,
    ⟨50331648000, [1, 2, 3], false, true⟩,
    ⟨52428800000, [], false, true⟩,
    ⟨54525952000, [], false, true⟩,
    ⟨56623104000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨58720256000, [], false, true⟩,
    ⟨60817408000, [], false, true⟩,
    ⟨62914560000, [1, 2], false, true⟩,
    ⟨65011712000, [1, 2, 3], false, true⟩,
    ⟨67108864000, [1, 2], false, true⟩,
    ⟨69206016000, [], false, true⟩,
    ⟨71303168000, [1, 2, 3], false, true⟩,
    ⟨73400320000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨75497472000, [], false, true⟩,
    ⟨77594624000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨79691776000, [], false, true⟩,
    ⟨81788928000, [1, 2, 3, 4], false, true⟩,
    ⟨83886080000, [1, 2, 3], false, true⟩,
    ⟨85983232000, [1, 2], false, true⟩,
    ⟨88080384000, [1, 2], false, true⟩,
    ⟨90177536000, [1, 2], false, true⟩,
    ⟨92274688000, [1, 2], false, true⟩,
    ⟨94371840000, [1, 2], false, true⟩,
    ⟨96468992000, [], false, true⟩,
    ⟨98566144000, [1, 2], false, true⟩,
    ⟨100663296000, [], false, true⟩,
    ⟨102760448000, [], false, true⟩]
  citas := [
    ⟨1, 4194304000, some 2, false⟩,
    ⟨2, 6291456000, none, false⟩,
    ⟨3, 8388608000, none, false⟩,
    ⟨4, 10485760000, none, false⟩,
    ⟨17, 18874368000, none, false⟩,
    ⟨10, 20971520000, some 4, false⟩,
    ⟨16, 20971520000, none, false⟩,
    ⟨18, 23068672000, none, false⟩,
    ⟨5, 25165824000, none, false⟩,
    ⟨6, 35651584000, none, false⟩,
    ⟨8, 37748736000, some 2, false⟩,
    ⟨0, 39845888000, none, false⟩,
    ⟨19, 41943040000, none, false⟩,
    ⟨20, 41943040000, none, false⟩,
    ⟨9, 44040192000, some 2, false⟩,
    ⟨11, 44040192000, none, false⟩,
    ⟨21, 44040192000, none, false⟩,
    ⟨26, 48234496000, none, false⟩,
    ⟨28, 48234496000, none, false⟩,
    ⟨12, 50331648000, none, false⟩,
    ⟨25, 52428800000, none, false⟩,
    ⟨27, 52428800000, none, false⟩,
    ⟨7, 54525952000, none, false⟩,
    ⟨13, 54525952000, none, false⟩,
    ⟨22, 54525952000, none, false⟩,
    ⟨14, 56623104000, none, false⟩,
    ⟨15, 56623104000, none, false⟩,
    ⟨23, 77594624000, none, false⟩,
    ⟨24, 85983232000, none, false⟩]

/-- Llei d’expropiació, del 3 de setembre de 1993 (Text refós sense caràcter oficial)

29 remisiones internas, 0 no resuelven. -/
theorem «L19930903B».remisiones : bienFormada «L19930903B» = true ∧ fallos «L19930903B» = [] := by
  decide +kernel

end AdLaw.Normas
