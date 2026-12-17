import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 26 de març del 2025, del programa d’ajuts per a la millora del parc immobiliari nacional, la millora de l’eficiència energètica dels edificis i l’ús de les energies renovables (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20250326B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [], false, true⟩,
    ⟨52428800000, [1, 2, 3, 4], false, true⟩,
    ⟨54525952000, [1, 2, 3], false, true⟩,
    ⟨56623104000, [], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, false⟩,
    ⟨3, 6291456000, none, false⟩,
    ⟨10, 10485760000, some 5, false⟩,
    ⟨14, 10485760000, none, false⟩,
    ⟨17, 10485760000, some 5, false⟩,
    ⟨4, 12582912000, none, true⟩,
    ⟨7, 16777216000, some 6, false⟩,
    ⟨16, 16777216000, some 4, false⟩,
    ⟨25, 16777216000, none, true⟩,
    ⟨1, 18874368000, some 1, true⟩,
    ⟨2, 18874368000, some 2, true⟩,
    ⟨6, 18874368000, some 3, false⟩,
    ⟨9, 18874368000, some 2, false⟩,
    ⟨19, 20971520000, some 2, false⟩,
    ⟨11, 23068672000, some 2, false⟩,
    ⟨12, 23068672000, some 3, false⟩,
    ⟨13, 23068672000, none, false⟩,
    ⟨15, 25165824000, some 1, false⟩,
    ⟨5, 27262976000, none, true⟩,
    ⟨18, 27262976000, none, false⟩,
    ⟨20, 27262976000, none, false⟩,
    ⟨22, 29360128000, none, false⟩,
    ⟨8, 31457280000, none, false⟩,
    ⟨21, 31457280000, none, false⟩,
    ⟨23, 35651584000, some 3, false⟩,
    ⟨24, 35651584000, some 3, false⟩]

/-- Reglament, del 26 de març del 2025, del programa d’ajuts per a la millora del parc immobiliari nacional, la millora de l’eficiència energètica dels edificis i l’ús de les energies renovables

26 remisiones internas, 0 no resuelven. -/
theorem «R20250326B».remisiones : bienFormada «R20250326B» = true ∧ fallos «R20250326B» = [] := by
  decide +kernel

end AdLaw.Normas
