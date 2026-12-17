import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 12/2019, del 15 de febrer, qualificada de tècniques de reproducció humana assistida (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2019012» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4], false, true⟩,
    ⟨35651584000, [1, 2, 3], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [1], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨48234496000, [1, 2, 3, 4], false, true⟩,
    ⟨50331648000, [], false, true⟩,
    ⟨52428800000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨54525952000, [1], false, true⟩,
    ⟨56623104000, [1, 2], false, true⟩,
    ⟨58720256000, [1, 2, 3, 4, 5, 6], false, true⟩]
  citas := [
    ⟨0, 2097152000, none, false⟩,
    ⟨12, 8388608000, none, true⟩,
    ⟨6, 10485760000, some 1, true⟩,
    ⟨1, 14680064000, none, false⟩,
    ⟨2, 14680064000, some 5, true⟩,
    ⟨9, 14680064000, some 5, true⟩,
    ⟨10, 14680064000, none, true⟩,
    ⟨11, 14680064000, none, true⟩,
    ⟨14, 14680064000, some 8, true⟩,
    ⟨15, 14680064000, some 7, true⟩,
    ⟨3, 16777216000, some 3, false⟩,
    ⟨13, 16777216000, some 1, false⟩,
    ⟨16, 16777216000, some 4, true⟩,
    ⟨4, 23068672000, none, true⟩,
    ⟨5, 23068672000, none, false⟩,
    ⟨8, 29360128000, none, false⟩,
    ⟨7, 33554432000, none, true⟩]

/-- Llei 12/2019, del 15 de febrer, qualificada de tècniques de reproducció humana assistida (Text refós sense caràcter oficial)

17 remisiones internas, 0 no resuelven. -/
theorem «L2019012».remisiones : bienFormada «L2019012» = true ∧ fallos «L2019012» = [] := by
  decide +kernel

end AdLaw.Normas
