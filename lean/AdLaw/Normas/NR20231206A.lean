import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 6 de desembre del 2023, dels barems dels honoraris remuneradors dels serveis del saig (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20231206A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨35651584000, [1], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [], false, true⟩]
  citas := [
    ⟨1, 4194304000, some 2, true⟩,
    ⟨2, 16777216000, none, true⟩,
    ⟨4, 16777216000, none, true⟩,
    ⟨5, 18874368000, some 2, true⟩,
    ⟨6, 18874368000, some 1, true⟩,
    ⟨7, 18874368000, some 1, true⟩,
    ⟨9, 18874368000, some 2, false⟩,
    ⟨3, 20971520000, none, true⟩,
    ⟨8, 20971520000, none, true⟩,
    ⟨10, 20971520000, some 2, true⟩,
    ⟨0, 25165824000, some 1, true⟩]

/-- Reglament, del 6 de desembre del 2023, dels barems dels honoraris remuneradors dels serveis del saig

11 remisiones internas, 0 no resuelven. -/
theorem «R20231206A».remisiones : bienFormada «R20231206A» = true ∧ fallos «R20231206A» = [] := by
  decide +kernel

end AdLaw.Normas
