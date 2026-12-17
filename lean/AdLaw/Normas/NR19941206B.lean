import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 6 de desembre del 1994, de centres privats (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-16) -/
def «R19941206B» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [], true, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [1, 2, 3], false, true⟩,
    ⟨33554432000, [1, 2, 3], false, true⟩,
    ⟨35651584000, [1, 2, 3], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [1, 2, 3], false, true⟩,
    ⟨46137344000, [1, 2], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [1, 2], false, true⟩,
    ⟨52428800000, [], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4], false, true⟩,
    ⟨56623104000, [1, 2, 3], false, true⟩,
    ⟨58720256000, [], false, true⟩,
    ⟨60817408000, [], false, true⟩,
    ⟨62914560000, [1, 2], false, true⟩,
    ⟨65011712000, [], false, true⟩]
  citas := [
    ⟨1, 4194304000, some 1, true⟩,
    ⟨2, 4194304000, some 3, true⟩,
    ⟨3, 4194304000, some 3, false⟩,
    ⟨4, 4194304000, some 3, false⟩,
    ⟨5, 4194304000, some 3, false⟩,
    ⟨6, 4194304000, some 1, false⟩,
    ⟨7, 4194304000, some 2, false⟩,
    ⟨22, 4194304000, some 1, false⟩,
    ⟨23, 4194304000, some 3, false⟩,
    ⟨31, 4194304000, some 2, false⟩,
    ⟨21, 6291456000, none, false⟩,
    ⟨24, 6291456000, some 2, false⟩,
    ⟨32, 6291456000, some 2, false⟩,
    ⟨8, 27262976000, none, false⟩,
    ⟨9, 27262976000, some 1, false⟩,
    ⟨10, 27262976000, some 1, false⟩,
    ⟨11, 27262976000, none, false⟩,
    ⟨12, 27262976000, some 1, false⟩,
    ⟨13, 27262976000, some 2, false⟩,
    ⟨14, 27262976000, none, false⟩,
    ⟨15, 27262976000, some 1, false⟩,
    ⟨16, 27262976000, some 2, false⟩,
    ⟨17, 27262976000, none, false⟩,
    ⟨18, 27262976000, some 1, false⟩,
    ⟨19, 27262976000, some 2, false⟩,
    ⟨20, 27262976000, some 1, false⟩,
    ⟨27, 27262976000, none, false⟩,
    ⟨36, 27262976000, none, false⟩,
    ⟨0, 41943040000, none, true⟩,
    ⟨26, 46137344000, some 1, false⟩,
    ⟨28, 46137344000, some 2, false⟩,
    ⟨29, 46137344000, some 1, false⟩,
    ⟨30, 46137344000, some 1, false⟩,
    ⟨34, 46137344000, some 1, false⟩,
    ⟨35, 46137344000, some 1, false⟩,
    ⟨38, 46137344000, none, false⟩,
    ⟨25, 48234496000, none, false⟩,
    ⟨33, 48234496000, none, false⟩,
    ⟨39, 48234496000, none, false⟩,
    ⟨37, 52428800000, none, false⟩]

/-- Reglament, del 6 de desembre del 1994, de centres privats (Text refós sense caràcter oficial)

40 remisiones internas, 0 no resuelven. -/
theorem «R19941206B».remisiones : bienFormada «R19941206B» = true ∧ fallos «R19941206B» = [] := by
  decide +kernel

end AdLaw.Normas
