import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 3 de juny del 2026, d’accés, adjudicació i gestió i del procediment per determinar el preu assequible del parc públic d’habitatge (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20260603A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [1, 2], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [1, 2, 3], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩,
    ⟨39845888000, [1, 2, 3], false, true⟩,
    ⟨41943040000, [1, 2], false, true⟩,
    ⟨44040192000, [1, 2, 3], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4, 5, 6], false, true⟩]
  citas := [
    ⟨0, 16777216000, none, false⟩,
    ⟨3, 20971520000, none, true⟩,
    ⟨5, 20971520000, some 1, false⟩,
    ⟨1, 25165824000, some 7, false⟩,
    ⟨2, 25165824000, some 7, false⟩,
    ⟨4, 25165824000, none, false⟩,
    ⟨6, 25165824000, none, false⟩,
    ⟨7, 25165824000, some 11, false⟩,
    ⟨8, 29360128000, none, false⟩]

/-- Reglament, del 3 de juny del 2026, d’accés, adjudicació i gestió i del procediment per determinar el preu assequible del parc públic d’habitatge

9 remisiones internas, 0 no resuelven. -/
theorem «R20260603A».remisiones : bienFormada «R20260603A» = true ∧ fallos «R20260603A» = [] := by
  decide +kernel

end AdLaw.Normas
