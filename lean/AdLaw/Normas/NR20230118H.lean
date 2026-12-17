import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 18 de gener del 2023, dels criteris de matriculació de les embarcacions d’esbarjo i esportives en el Registre d’Embarcacions d’Esbarjo i Esportives (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20230118H» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [1, 2, 3], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [1, 2], false, true⟩]
  citas := [
    ⟨3, 6291456000, some 7, true⟩,
    ⟨4, 6291456000, some 8, true⟩,
    ⟨6, 6291456000, some 7, true⟩,
    ⟨7, 6291456000, some 8, true⟩,
    ⟨9, 6291456000, some 11, true⟩,
    ⟨2, 12582912000, none, true⟩,
    ⟨5, 12582912000, none, true⟩,
    ⟨8, 12582912000, none, true⟩,
    ⟨0, 16777216000, none, true⟩,
    ⟨1, 18874368000, none, true⟩]

/-- Reglament, del 18 de gener del 2023, dels criteris de matriculació de les embarcacions d’esbarjo i esportives en el Registre d’Embarcacions d’Esbarjo i Esportives

10 remisiones internas, 0 no resuelven. -/
theorem «R20230118H».remisiones : bienFormada «R20230118H» = true ∧ fallos «R20230118H» = [] := by
  decide +kernel

end AdLaw.Normas
