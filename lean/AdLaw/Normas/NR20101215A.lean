import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 15 de desembre del 2010, regulador de l’ús dels ginys mòbils d’eruga destinats a desplaçar persones o coses i a utilitzar-los fora de les vies públiques obertes al trànsit (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20101215A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [1, 2, 3], false, true⟩,
    ⟨33554432000, [1, 2, 3], false, true⟩,
    ⟨35651584000, [1, 3], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [1], false, true⟩,
    ⟨44040192000, [1, 2, 3], false, true⟩,
    ⟨46137344000, [1, 2], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [1, 2], false, true⟩,
    ⟨52428800000, [], false, true⟩]
  citas := [
    ⟨2, 12582912000, none, false⟩,
    ⟨3, 23068672000, none, true⟩,
    ⟨4, 25165824000, none, true⟩,
    ⟨0, 31457280000, none, true⟩,
    ⟨1, 33554432000, none, true⟩,
    ⟨5, 41943040000, none, false⟩,
    ⟨6, 41943040000, none, true⟩]

/-- Reglament, del 15 de desembre del 2010, regulador de l’ús dels ginys mòbils d’eruga destinats a desplaçar persones o coses i a utilitzar-los fora de les vies públiques obertes al trànsit

7 remisiones internas, 0 no resuelven. -/
theorem «R20101215A».remisiones : bienFormada «R20101215A» = true ∧ fallos «R20101215A» = [] := by
  decide +kernel

end AdLaw.Normas
