import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 94/2010, del 29 de desembre, de l’impost sobre la renda dels no-residents fiscals (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2010094» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [1, 2, 3], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨44040192000, [1, 2, 3], false, true⟩,
    ⟨46137344000, [], false, true⟩,
    ⟨48234496000, [1, 2, 3], false, true⟩,
    ⟨50331648000, [], false, true⟩,
    ⟨52428800000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨54525952000, [], false, true⟩,
    ⟨56623104000, [1, 2], false, true⟩,
    ⟨58720256000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨58720256064, [1, 2], false, true⟩,
    ⟨60817408000, [], false, true⟩,
    ⟨62914560000, [], false, true⟩,
    ⟨65011712000, [], true, true⟩,
    ⟨67108864000, [1], false, true⟩,
    ⟨69206016000, [1, 2, 3, 4], false, true⟩,
    ⟨69206016064, [1, 2, 3, 4, 5], false, true⟩,
    ⟨69206016128, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨71303168000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨73400320000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨75497472000, [1, 2, 3, 4], false, true⟩,
    ⟨75497472064, [1, 2, 3, 4], false, true⟩,
    ⟨77594624000, [], false, true⟩,
    ⟨79691776000, [1, 2, 3], false, true⟩,
    ⟨81788928000, [1, 2, 3, 4], false, true⟩,
    ⟨83886080000, [1, 2, 3], false, true⟩,
    ⟨85983232000, [], false, true⟩]
  citas := [
    ⟨18, 8388608000, none, false⟩,
    ⟨19, 8388608000, none, false⟩,
    ⟨10, 10485760000, none, false⟩,
    ⟨1, 12582912000, none, false⟩,
    ⟨25, 12582912000, none, false⟩,
    ⟨27, 12582912000, some 1, false⟩,
    ⟨26, 25165824000, none, false⟩,
    ⟨2, 27262976000, none, false⟩,
    ⟨13, 31457280000, none, true⟩,
    ⟨21, 31457280000, none, false⟩,
    ⟨22, 31457280000, none, true⟩,
    ⟨23, 31457280000, none, false⟩,
    ⟨5, 50331648000, none, false⟩,
    ⟨20, 50331648000, none, false⟩,
    ⟨3, 52428800000, none, false⟩,
    ⟨9, 52428800000, none, false⟩,
    ⟨6, 54525952000, none, false⟩,
    ⟨7, 56623104000, none, false⟩,
    ⟨8, 58720256000, none, false⟩,
    ⟨14, 58720256064, some 1, false⟩,
    ⟨17, 58720256064, some 1, false⟩,
    ⟨24, 58720256064, some 1, false⟩,
    ⟨15, 69206016128, none, false⟩,
    ⟨0, 71303168000, none, false⟩,
    ⟨11, 71303168000, none, false⟩,
    ⟨4, 73400320000, none, false⟩,
    ⟨12, 73400320000, none, false⟩,
    ⟨16, 73400320000, some 5, false⟩]

/-- Llei 94/2010, del 29 de desembre, de l’impost sobre la renda dels no-residents fiscals (Text refós sense caràcter oficial)

28 remisiones internas, 0 no resuelven. -/
theorem «L2010094».remisiones : bienFormada «L2010094» = true ∧ fallos «L2010094» = [] := by
  decide +kernel

end AdLaw.Normas
