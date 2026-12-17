import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 33/2021, del 2 de desembre, de transparència, accés a la informació pública i govern obert (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2021033» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨31457280000, [1, 2, 3], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨37748736000, [1, 2, 3], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨44040192000, [1, 2], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [1, 2], false, true⟩,
    ⟨52428800000, [1, 2], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨56623104000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨58720256000, [1, 2, 3], false, true⟩,
    ⟨60817408000, [1, 2], false, true⟩,
    ⟨62914560000, [1, 2, 3, 4], false, true⟩,
    ⟨65011712000, [1, 2, 3, 4], false, true⟩,
    ⟨67108864000, [1, 2], false, true⟩,
    ⟨69206016000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨71303168000, [], false, true⟩,
    ⟨73400320000, [], false, true⟩]
  citas := [
    ⟨0, 6291456000, some 1, false⟩,
    ⟨1, 6291456000, some 1, false⟩,
    ⟨2, 6291456000, some 1, false⟩,
    ⟨3, 6291456000, some 1, false⟩,
    ⟨6, 6291456000, some 1, false⟩,
    ⟨7, 6291456000, some 1, false⟩,
    ⟨8, 6291456000, some 1, false⟩,
    ⟨9, 6291456000, some 1, false⟩,
    ⟨21, 6291456000, some 3, false⟩,
    ⟨24, 6291456000, some 3, false⟩,
    ⟨28, 6291456000, some 1, false⟩,
    ⟨27, 8388608000, some 3, false⟩,
    ⟨4, 23068672000, none, false⟩,
    ⟨10, 23068672000, some 1, false⟩,
    ⟨5, 25165824000, none, false⟩,
    ⟨15, 33554432000, some 2, false⟩,
    ⟨17, 33554432000, some 2, false⟩,
    ⟨11, 37748736000, some 2, false⟩,
    ⟨16, 41943040000, none, false⟩,
    ⟨13, 44040192000, none, false⟩,
    ⟨14, 44040192000, none, false⟩,
    ⟨12, 46137344000, none, false⟩,
    ⟨18, 50331648000, some 1, false⟩,
    ⟨23, 50331648000, none, false⟩,
    ⟨26, 50331648000, none, false⟩,
    ⟨19, 52428800000, some 2, false⟩,
    ⟨20, 54525952000, none, false⟩,
    ⟨25, 58720256000, none, false⟩,
    ⟨22, 60817408000, some 1, false⟩]

/-- Llei 33/2021, del 2 de desembre, de transparència, accés a la informació pública i govern obert (Text refós sense caràcter oficial)

29 remisiones internas, 0 no resuelven. -/
theorem «L2021033».remisiones : bienFormada «L2021033» = true ∧ fallos «L2021033» = [] := by
  decide +kernel

end AdLaw.Normas
