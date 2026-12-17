import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 8/2018, del 17 de maig, dels serveis de pagament i el diner electrònic (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2018008» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4], false, true⟩,
    ⟨39845888000, [1, 2], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [1, 2], false, true⟩,
    ⟨46137344000, [], false, true⟩,
    ⟨48234496000, [1, 2, 3], false, true⟩,
    ⟨50331648000, [1, 2], false, true⟩,
    ⟨52428800000, [], false, true⟩,
    ⟨54525952000, [], false, true⟩,
    ⟨56623104000, [1, 2, 3], false, true⟩,
    ⟨58720256000, [1, 2, 3], false, true⟩,
    ⟨60817408000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨62914560000, [1, 2, 3], false, true⟩,
    ⟨65011712000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨67108864000, [], false, true⟩,
    ⟨69206016000, [1, 2, 3], false, true⟩,
    ⟨71303168000, [1, 2, 3, 4], false, true⟩,
    ⟨73400320000, [1, 2, 3, 4], false, true⟩,
    ⟨75497472000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨4, 4194304000, some 2, false⟩,
    ⟨7, 4194304000, some 2, false⟩,
    ⟨9, 4194304000, some 3, false⟩,
    ⟨10, 4194304000, some 3, false⟩,
    ⟨11, 4194304000, some 3, false⟩,
    ⟨12, 4194304000, some 3, false⟩,
    ⟨13, 4194304000, some 3, false⟩,
    ⟨15, 4194304000, some 2, false⟩,
    ⟨28, 4194304000, some 2, false⟩,
    ⟨29, 4194304000, some 1, false⟩,
    ⟨2, 8388608000, some 1, false⟩,
    ⟨3, 8388608000, some 1, false⟩,
    ⟨26, 8388608000, some 1, false⟩,
    ⟨30, 8388608000, some 1, false⟩,
    ⟨0, 10485760000, none, false⟩,
    ⟨5, 12582912000, some 2, false⟩,
    ⟨6, 12582912000, some 2, false⟩,
    ⟨8, 12582912000, some 2, false⟩,
    ⟨25, 12582912000, some 2, false⟩,
    ⟨27, 12582912000, some 3, false⟩,
    ⟨16, 14680064000, none, false⟩,
    ⟨17, 16777216000, none, false⟩,
    ⟨18, 16777216000, none, true⟩,
    ⟨19, 25165824000, none, false⟩,
    ⟨1, 27262976000, none, false⟩,
    ⟨23, 27262976000, some 6, true⟩,
    ⟨24, 27262976000, some 8, true⟩,
    ⟨32, 29360128000, none, false⟩,
    ⟨20, 35651584000, none, false⟩,
    ⟨21, 56623104000, none, false⟩,
    ⟨37, 60817408000, some 1, false⟩,
    ⟨38, 60817408000, some 2, false⟩,
    ⟨39, 60817408000, some 1, false⟩,
    ⟨40, 60817408000, some 2, false⟩,
    ⟨41, 60817408000, some 3, false⟩,
    ⟨42, 60817408000, some 3, false⟩,
    ⟨22, 62914560000, none, false⟩,
    ⟨31, 62914560000, some 1, false⟩,
    ⟨33, 62914560000, some 1, false⟩,
    ⟨34, 62914560000, some 1, false⟩,
    ⟨35, 62914560000, some 1, false⟩,
    ⟨36, 62914560000, some 1, false⟩,
    ⟨44, 69206016000, none, false⟩,
    ⟨43, 73400320000, none, false⟩,
    ⟨14, 75497472000, none, false⟩]

/-- Llei 8/2018, del 17 de maig, dels serveis de pagament i el diner electrònic (Text refós sense caràcter oficial)

45 remisiones internas, 0 no resuelven. -/
theorem «L2018008».remisiones : bienFormada «L2018008» = true ∧ fallos «L2018008» = [] := by
  decide +kernel

end AdLaw.Normas
