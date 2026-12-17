import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 4 de maig del 2022, del servei de la Cambra de Comerç, Indústria i Serveis d’Andorra anomenat Centre de Resolució de Conflictes Empresarials (CRCE) (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20220504E» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨27262976000, [1, 2, 3], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [1, 2], false, true⟩,
    ⟨37748736000, [1, 2, 3], false, true⟩,
    ⟨39845888000, [1, 2, 4, 5, 6, 7, 8], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4], false, true⟩,
    ⟨44040192000, [1, 2, 3, 4], false, true⟩,
    ⟨46137344000, [1, 2], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [1, 2], false, true⟩,
    ⟨52428800000, [1, 2, 3, 4, 5], false, true⟩]
  citas := [
    ⟨1, 25165824000, none, true⟩,
    ⟨5, 25165824000, none, true⟩,
    ⟨0, 37748736000, some 2, true⟩,
    ⟨2, 37748736000, none, false⟩,
    ⟨3, 37748736000, some 1, false⟩,
    ⟨4, 37748736000, some 2, false⟩,
    ⟨6, 37748736000, none, false⟩,
    ⟨7, 37748736000, none, true⟩,
    ⟨8, 37748736000, some 2, false⟩,
    ⟨9, 37748736000, some 2, true⟩,
    ⟨10, 37748736000, some 1, true⟩,
    ⟨11, 37748736000, some 2, false⟩,
    ⟨12, 52428800000, some 2, false⟩,
    ⟨13, 52428800000, some 1, true⟩]

/-- Reglament, del 4 de maig del 2022, del servei de la Cambra de Comerç, Indústria i Serveis d’Andorra anomenat Centre de Resolució de Conflictes Empresarials (CRCE) (Text refós sense caràcter oficial)

14 remisiones internas, 0 no resuelven. -/
theorem «R20220504E».remisiones : bienFormada «R20220504E» = true ∧ fallos «R20220504E» = [] := by
  decide +kernel

end AdLaw.Normas
