import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 2 de juny del 2021, d’ancoratges al terreny (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20210602B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [1, 2, 3], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [], false, true⟩,
    ⟨52428800000, [], false, true⟩,
    ⟨54525952000, [1, 2, 3], false, true⟩,
    ⟨56623104000, [], false, true⟩,
    ⟨58720256000, [1, 2, 3], false, true⟩,
    ⟨60817408000, [1, 2], false, true⟩,
    ⟨62914560000, [], false, true⟩,
    ⟨65011712000, [1, 2, 3, 4], false, true⟩,
    ⟨67108864000, [], false, true⟩,
    ⟨69206016000, [], false, true⟩,
    ⟨71303168000, [], false, true⟩,
    ⟨73400320000, [], false, true⟩,
    ⟨75497472000, [], false, true⟩,
    ⟨77594624000, [], false, true⟩,
    ⟨79691776000, [], false, true⟩,
    ⟨81788928000, [], false, true⟩,
    ⟨83886080000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨85983232000, [], false, true⟩]
  citas := [
    ⟨15, 12582912000, some 2, false⟩,
    ⟨8, 14680064000, none, false⟩,
    ⟨9, 16777216000, none, false⟩,
    ⟨10, 18874368000, none, false⟩,
    ⟨0, 31457280000, none, false⟩,
    ⟨1, 33554432000, none, false⟩,
    ⟨7, 33554432000, none, false⟩,
    ⟨2, 37748736000, none, false⟩,
    ⟨3, 37748736000, none, false⟩,
    ⟨6, 37748736000, none, false⟩,
    ⟨5, 39845888000, none, false⟩,
    ⟨11, 39845888000, none, false⟩,
    ⟨12, 44040192000, none, false⟩,
    ⟨13, 44040192000, none, false⟩,
    ⟨14, 46137344000, none, false⟩,
    ⟨4, 48234496000, none, false⟩,
    ⟨21, 60817408000, none, false⟩,
    ⟨19, 62914560000, none, false⟩,
    ⟨20, 62914560000, none, false⟩,
    ⟨22, 62914560000, none, false⟩,
    ⟨23, 62914560000, none, false⟩,
    ⟨16, 73400320000, none, false⟩,
    ⟨17, 75497472000, none, false⟩,
    ⟨18, 79691776000, none, false⟩]

/-- Reglament, del 2 de juny del 2021, d’ancoratges al terreny (Text refós sense caràcter oficial)

24 remisiones internas, 0 no resuelven. -/
theorem «R20210602B».remisiones : bienFormada «R20210602B» = true ∧ fallos «R20210602B» = [] := by
  decide +kernel

end AdLaw.Normas
