import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 10/2024, del 27 de maig, d’auditoria de comptes del Principat d’Andorra (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2024010» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨46137344000, [], false, true⟩,
    ⟨48234496000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨50331648000, [1, 2], false, true⟩,
    ⟨52428800000, [1, 2, 3, 4], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨56623104000, [], false, true⟩,
    ⟨58720256000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨60817408000, [1, 2], false, true⟩,
    ⟨62914560000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨65011712000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12], false, true⟩,
    ⟨67108864000, [1, 2, 3], false, true⟩,
    ⟨69206016000, [1, 2, 3], false, true⟩,
    ⟨71303168000, [], false, true⟩,
    ⟨73400320000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨75497472000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨77594624000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨79691776000, [], false, true⟩]
  citas := [
    ⟨21, 2097152000, none, true⟩,
    ⟨22, 2097152000, none, true⟩,
    ⟨0, 16777216000, none, true⟩,
    ⟨8, 18874368000, none, false⟩,
    ⟨9, 18874368000, none, true⟩,
    ⟨24, 18874368000, none, true⟩,
    ⟨27, 18874368000, some 2, false⟩,
    ⟨1, 20971520000, none, true⟩,
    ⟨23, 20971520000, none, true⟩,
    ⟨25, 20971520000, none, true⟩,
    ⟨28, 20971520000, none, true⟩,
    ⟨4, 25165824000, none, true⟩,
    ⟨6, 31457280000, none, false⟩,
    ⟨7, 31457280000, some 4, true⟩,
    ⟨10, 31457280000, none, true⟩,
    ⟨13, 31457280000, none, true⟩,
    ⟨18, 31457280000, some 6, false⟩,
    ⟨11, 33554432000, none, true⟩,
    ⟨14, 33554432000, none, true⟩,
    ⟨12, 35651584000, none, true⟩,
    ⟨15, 35651584000, none, true⟩,
    ⟨16, 37748736000, none, true⟩,
    ⟨20, 39845888000, none, false⟩,
    ⟨2, 46137344000, none, false⟩,
    ⟨3, 46137344000, none, false⟩,
    ⟨5, 46137344000, none, false⟩,
    ⟨26, 46137344000, none, true⟩,
    ⟨17, 67108864000, some 3, false⟩,
    ⟨19, 67108864000, some 3, false⟩]

/-- Llei 10/2024, del 27 de maig, d’auditoria de comptes del Principat d’Andorra (Text refós sense caràcter oficial)

29 remisiones internas, 0 no resuelven. -/
theorem «L2024010».remisiones : bienFormada «L2024010» = true ∧ fallos «L2024010» = [] := by
  decide +kernel

end AdLaw.Normas
