import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 20/2014, del 16 d’octubre, reguladora de la contractació electrònica i dels operadors que desenvolupen la seva activitat econòmica en un espai digital (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2014020» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [1, 2], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [1, 2, 3], false, true⟩,
    ⟨39845888000, [1, 2, 3], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨44040192000, [1, 2, 3, 4], false, true⟩,
    ⟨46137344000, [1, 2], false, true⟩,
    ⟨48234496000, [1, 2, 3], false, true⟩,
    ⟨50331648000, [1, 2], false, true⟩,
    ⟨52428800000, [1, 2, 3, 4], false, true⟩,
    ⟨54525952000, [1, 2, 3], false, true⟩,
    ⟨56623104000, [], false, true⟩,
    ⟨58720256000, [1, 2, 3], false, true⟩,
    ⟨60817408000, [], false, true⟩,
    ⟨62914560000, [], false, true⟩,
    ⟨65011712000, [1, 2], false, true⟩,
    ⟨67108864000, [], false, true⟩,
    ⟨69206016000, [], false, true⟩,
    ⟨71303168000, [], false, true⟩,
    ⟨73400320000, [1, 2], false, true⟩,
    ⟨75497472000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨77594624000, [1, 2, 3, 4], false, true⟩,
    ⟨79691776000, [], false, true⟩,
    ⟨81788928000, [], false, true⟩,
    ⟨83886080000, [1, 2], false, true⟩,
    ⟨85983232000, [1, 2, 3, 4], false, true⟩,
    ⟨88080384000, [1, 2, 3], false, true⟩,
    ⟨90177536000, [1, 2, 3, 4], false, true⟩,
    ⟨92274688000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨94371840000, [], false, true⟩,
    ⟨96468992000, [], false, true⟩,
    ⟨98566144000, [1, 2], false, true⟩,
    ⟨100663296000, [1, 2, 3], false, true⟩,
    ⟨102760448000, [], false, true⟩]
  citas := [
    ⟨10, 2097152000, some 2, false⟩,
    ⟨11, 2097152000, some 2, false⟩,
    ⟨17, 12582912000, none, false⟩,
    ⟨25, 12582912000, none, false⟩,
    ⟨16, 14680064000, none, false⟩,
    ⟨26, 16777216000, none, false⟩,
    ⟨4, 23068672000, some 3, false⟩,
    ⟨5, 23068672000, none, false⟩,
    ⟨1, 25165824000, none, false⟩,
    ⟨0, 29360128000, none, false⟩,
    ⟨2, 29360128000, none, false⟩,
    ⟨3, 29360128000, none, false⟩,
    ⟨6, 29360128000, none, false⟩,
    ⟨7, 29360128000, none, false⟩,
    ⟨8, 29360128000, none, false⟩,
    ⟨9, 29360128000, none, false⟩,
    ⟨18, 37748736000, some 1, false⟩,
    ⟨19, 37748736000, some 2, false⟩,
    ⟨21, 37748736000, none, false⟩,
    ⟨27, 37748736000, some 1, false⟩,
    ⟨28, 37748736000, some 2, false⟩,
    ⟨20, 39845888000, none, false⟩,
    ⟨22, 39845888000, none, false⟩,
    ⟨29, 39845888000, none, false⟩,
    ⟨23, 41943040000, none, false⟩,
    ⟨12, 52428800000, none, false⟩,
    ⟨13, 52428800000, none, false⟩,
    ⟨14, 52428800000, none, false⟩,
    ⟨15, 52428800000, none, false⟩,
    ⟨24, 52428800000, none, false⟩,
    ⟨30, 85983232000, none, false⟩,
    ⟨31, 96468992000, none, false⟩]

/-- Llei 20/2014, del 16 d’octubre, reguladora de la contractació electrònica i dels operadors que desenvolupen la seva activitat econòmica en un espai digital (Text refós sense caràcter oficial)

32 remisiones internas, 0 no resuelven. -/
theorem «L2014020».remisiones : bienFormada «L2014020» = true ∧ fallos «L2014020» = [] := by
  decide +kernel

end AdLaw.Normas
