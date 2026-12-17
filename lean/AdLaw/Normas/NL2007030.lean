import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 30/2007, del 20 de desembre, de la comptabilitat dels empresaris (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2007030» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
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
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨37748736000, [1, 2, 3], false, true⟩,
    ⟨39845888000, [1, 2], false, true⟩,
    ⟨41943040000, [1, 2, 3], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [1, 2, 3], false, true⟩,
    ⟨48234496000, [1, 2], false, true⟩,
    ⟨50331648000, [1, 2, 3], false, true⟩,
    ⟨52428800000, [1, 2, 3, 4], false, true⟩,
    ⟨54525952000, [], false, true⟩,
    ⟨56623104000, [], false, true⟩,
    ⟨58720256000, [1, 2], false, true⟩,
    ⟨60817408000, [], false, true⟩,
    ⟨62914560000, [], false, true⟩,
    ⟨65011712000, [], false, true⟩,
    ⟨67108864000, [], false, true⟩,
    ⟨69206016000, [], false, true⟩,
    ⟨71303168000, [1, 2, 3, 4], false, true⟩,
    ⟨73400320000, [1, 2], false, true⟩,
    ⟨75497472000, [1, 2, 3, 4], false, true⟩,
    ⟨77594624000, [1, 2], false, true⟩,
    ⟨79691776000, [2, 3, 4, 5], false, true⟩,
    ⟨81788928000, [1, 2, 3, 4], false, true⟩,
    ⟨83886080000, [], false, true⟩,
    ⟨85983232000, [1, 2, 3], false, true⟩,
    ⟨88080384000, [1, 2, 3, 4], false, true⟩,
    ⟨90177536000, [1, 2], false, true⟩,
    ⟨92274688000, [1, 2], false, true⟩,
    ⟨94371840000, [1, 2], false, true⟩,
    ⟨96468992000, [1, 2, 3], false, true⟩,
    ⟨98566144000, [1, 2], false, true⟩]
  citas := [
    ⟨7, 8388608000, none, false⟩,
    ⟨6, 16777216000, none, false⟩,
    ⟨14, 20971520000, none, false⟩,
    ⟨15, 23068672000, none, false⟩,
    ⟨9, 29360128000, none, false⟩,
    ⟨10, 31457280000, none, false⟩,
    ⟨11, 33554432000, none, false⟩,
    ⟨12, 35651584000, none, false⟩,
    ⟨13, 35651584000, none, false⟩,
    ⟨8, 37748736000, none, false⟩,
    ⟨16, 39845888000, none, false⟩,
    ⟨4, 44040192000, none, true⟩,
    ⟨5, 67108864000, none, true⟩,
    ⟨0, 69206016000, none, false⟩,
    ⟨2, 69206016000, none, true⟩,
    ⟨1, 71303168000, none, false⟩,
    ⟨3, 71303168000, none, true⟩,
    ⟨18, 73400320000, none, false⟩,
    ⟨17, 85983232000, some 1, false⟩,
    ⟨19, 85983232000, some 2, false⟩,
    ⟨20, 85983232000, some 3, false⟩]

/-- Llei 30/2007, del 20 de desembre, de la comptabilitat dels empresaris (Text refós sense caràcter oficial)

21 remisiones internas, 0 no resuelven. -/
theorem «L2007030».remisiones : bienFormada «L2007030» = true ∧ fallos «L2007030» = [] := by
  decide +kernel

end AdLaw.Normas
