import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 10 de maig del 2023, de les estades formatives de la formació professional en empresa en la formació professional inicial i el batxillerat professional del sistema educatiu andorrà (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20230510E» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨23068672000, [1, 2, 3, 5], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], false, true⟩,
    ⟨27262976000, [1, 2, 3], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨33554432000, [1, 2, 3], false, true⟩,
    ⟨35651584000, [1, 2, 3], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨44040192000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4], false, true⟩,
    ⟨48234496000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨50331648000, [1, 2, 3, 4, 5], false, true⟩]
  citas := [
    ⟨5, 12582912000, none, false⟩,
    ⟨2, 16777216000, none, false⟩,
    ⟨1, 18874368000, none, false⟩,
    ⟨0, 20971520000, none, false⟩,
    ⟨11, 20971520000, none, false⟩,
    ⟨3, 23068672000, none, false⟩,
    ⟨6, 23068672000, none, false⟩,
    ⟨13, 29360128000, some 3, false⟩,
    ⟨4, 31457280000, none, false⟩,
    ⟨7, 31457280000, none, false⟩,
    ⟨15, 35651584000, none, false⟩,
    ⟨8, 39845888000, none, false⟩,
    ⟨14, 44040192000, none, true⟩,
    ⟨16, 44040192000, some 5, true⟩,
    ⟨10, 46137344000, none, true⟩,
    ⟨9, 48234496000, some 8, false⟩,
    ⟨12, 48234496000, none, true⟩]

/-- Reglament, del 10 de maig del 2023, de les estades formatives de la formació professional en empresa en la formació professional inicial i el batxillerat professional del sistema educatiu andorrà

17 remisiones internas, 0 no resuelven. -/
theorem «R20230510E».remisiones : bienFormada «R20230510E» = true ∧ fallos «R20230510E» = [] := by
  decide +kernel

end AdLaw.Normas
