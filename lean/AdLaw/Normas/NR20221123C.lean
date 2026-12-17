import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 23 de novembre del 2022, pel qual s’aprova el reglament de desenvolupament dels requisits per exercir com a veedor digital, les obligacions del veedor digital i el règim disciplinari i sancionador (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20221123C» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4], false, true⟩,
    ⟨33554432000, [1, 2, 3], false, true⟩,
    ⟨35651584000, [1, 2, 3], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩,
    ⟨39845888000, [1, 2], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨48234496000, [], false, true⟩]
  citas := [
    ⟨0, 14680064000, some 1, true⟩,
    ⟨2, 18874368000, none, true⟩,
    ⟨3, 18874368000, none, true⟩,
    ⟨1, 35651584000, none, true⟩]

/-- Reglament, del 23 de novembre del 2022, pel qual s’aprova el reglament de desenvolupament dels requisits per exercir com a veedor digital, les obligacions del veedor digital i el règim disciplinari i sancionador

4 remisiones internas, 0 no resuelven. -/
theorem «R20221123C».remisiones : bienFormada «R20221123C» = true ∧ fallos «R20221123C» = [] := by
  decide +kernel

end AdLaw.Normas
