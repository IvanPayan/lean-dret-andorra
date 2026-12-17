import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 28 de juny del 2017, regulador de les disposicions mínimes de seguretat i de salut per protegir els treballadors contra els riscos relacionats amb l’exposició a l’amiant (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20170628B» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [1, 2, 3], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [1, 2, 3], false, true⟩,
    ⟨48234496000, [1, 2, 3], false, true⟩,
    ⟨50331648000, [], false, true⟩,
    ⟨52428800000, [], false, true⟩]
  citas := [
    ⟨7, 6291456000, none, false⟩,
    ⟨11, 6291456000, none, false⟩,
    ⟨13, 6291456000, some 1, false⟩,
    ⟨14, 6291456000, some 1, false⟩,
    ⟨15, 6291456000, some 2, false⟩,
    ⟨17, 6291456000, some 1, false⟩,
    ⟨23, 6291456000, none, false⟩,
    ⟨24, 6291456000, none, false⟩,
    ⟨2, 8388608000, none, false⟩,
    ⟨0, 12582912000, none, false⟩,
    ⟨8, 12582912000, none, false⟩,
    ⟨21, 12582912000, some 5, false⟩,
    ⟨1, 14680064000, some 1, false⟩,
    ⟨9, 14680064000, some 1, false⟩,
    ⟨10, 14680064000, some 1, false⟩,
    ⟨19, 14680064000, some 1, false⟩,
    ⟨20, 14680064000, some 1, false⟩,
    ⟨25, 14680064000, some 1, false⟩,
    ⟨12, 16777216000, none, true⟩,
    ⟨16, 23068672000, none, false⟩,
    ⟨22, 27262976000, none, false⟩,
    ⟨18, 31457280000, none, false⟩,
    ⟨3, 46137344000, none, false⟩,
    ⟨5, 46137344000, none, false⟩,
    ⟨4, 48234496000, none, false⟩,
    ⟨6, 48234496000, none, false⟩]

/-- Reglament, del 28 de juny del 2017, regulador de les disposicions mínimes de seguretat i de salut per protegir els treballadors contra els riscos relacionats amb l’exposició a l’amiant

26 remisiones internas, 0 no resuelven. -/
theorem «R20170628B».remisiones : bienFormada «R20170628B» = true ∧ fallos «R20170628B» = [] := by
  decide +kernel

end AdLaw.Normas
