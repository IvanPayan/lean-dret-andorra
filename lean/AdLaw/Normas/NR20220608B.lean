import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 8 de juny del 2022, d’accés i promoció al Cos de Prevenció i Extinció d’Incendis i Salvaments (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20220608B» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [1, 2], false, true⟩,
    ⟨33554432000, [1, 2, 3], false, true⟩,
    ⟨35651584000, [1, 2, 3], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4], false, true⟩,
    ⟨39845888000, [1, 2, 3], false, true⟩,
    ⟨41943040000, [1, 2, 3], false, true⟩,
    ⟨44040192000, [1, 2, 3, 4], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨48234496000, [1, 2, 3, 4], false, true⟩,
    ⟨50331648000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨52428800000, [], false, true⟩]
  citas := [
    ⟨2, 6291456000, some 2, true⟩,
    ⟨3, 6291456000, some 2, false⟩,
    ⟨4, 6291456000, some 2, false⟩,
    ⟨5, 6291456000, some 2, false⟩,
    ⟨1, 10485760000, some 2, false⟩,
    ⟨0, 44040192000, none, true⟩,
    ⟨6, 44040192000, none, true⟩]

/-- Reglament, del 8 de juny del 2022, d’accés i promoció al Cos de Prevenció i Extinció d’Incendis i Salvaments

7 remisiones internas, 0 no resuelven. -/
theorem «R20220608B».remisiones : bienFormada «R20220608B» = true ∧ fallos «R20220608B» = [] := by
  decide +kernel

end AdLaw.Normas
