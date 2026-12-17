import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 13 de novembre del 2024, de procediments d’arranjament (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20241113A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨31457280000, [1, 2, 3], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨48234496000, [1, 2, 3, 4], false, true⟩]
  citas := [
    ⟨4, 8388608000, none, true⟩,
    ⟨11, 10485760000, none, true⟩,
    ⟨1, 12582912000, some 1, false⟩,
    ⟨0, 14680064000, none, false⟩,
    ⟨5, 14680064000, none, false⟩,
    ⟨8, 14680064000, none, false⟩,
    ⟨6, 18874368000, none, true⟩,
    ⟨9, 18874368000, none, true⟩,
    ⟨2, 20971520000, none, false⟩,
    ⟨3, 29360128000, none, false⟩,
    ⟨7, 31457280000, none, true⟩,
    ⟨10, 31457280000, none, true⟩,
    ⟨12, 31457280000, none, true⟩,
    ⟨13, 41943040000, none, true⟩,
    ⟨16, 41943040000, none, true⟩,
    ⟨19, 41943040000, none, true⟩,
    ⟨14, 44040192000, none, true⟩,
    ⟨17, 44040192000, none, true⟩,
    ⟨20, 44040192000, none, true⟩,
    ⟨15, 46137344000, none, true⟩,
    ⟨18, 46137344000, none, true⟩,
    ⟨21, 46137344000, none, true⟩]

/-- Reglament, del 13 de novembre del 2024, de procediments d’arranjament

22 remisiones internas, 0 no resuelven. -/
theorem «R20241113A».remisiones : bienFormada «R20241113A» = true ∧ fallos «R20241113A» = [] := by
  decide +kernel

end AdLaw.Normas
