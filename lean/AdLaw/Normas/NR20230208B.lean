import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 8 de febrer del 2023, dels ascensors i dels aparells d’elevació. (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20230208B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [], false, true⟩]
  citas := [
    ⟨0, 4194304000, none, false⟩,
    ⟨3, 6291456000, some 6, true⟩,
    ⟨4, 6291456000, some 7, true⟩,
    ⟨7, 8388608000, none, false⟩,
    ⟨8, 8388608000, none, true⟩,
    ⟨2, 18874368000, some 2, true⟩,
    ⟨1, 20971520000, none, true⟩,
    ⟨5, 27262976000, none, true⟩,
    ⟨6, 29360128000, none, true⟩,
    ⟨9, 29360128000, none, true⟩]

/-- Reglament, del 8 de febrer del 2023, dels ascensors i dels aparells d’elevació.

10 remisiones internas, 0 no resuelven. -/
theorem «R20230208B».remisiones : bienFormada «R20230208B» = true ∧ fallos «R20230208B» = [] := by
  decide +kernel

end AdLaw.Normas
