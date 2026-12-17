import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 3 d’agost del 2016, relatiu a la protecció dels animals en el moment de la matança (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20160803A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [1, 2, 3], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨33554432000, [1, 2, 3], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨39845888000, [1, 2], false, true⟩,
    ⟨41943040000, [], false, true⟩]
  citas := [
    ⟨0, 6291456000, some 1, false⟩,
    ⟨3, 6291456000, some 1, false⟩,
    ⟨4, 10485760000, none, false⟩,
    ⟨8, 10485760000, none, false⟩,
    ⟨9, 10485760000, none, false⟩,
    ⟨16, 10485760000, none, false⟩,
    ⟨1, 12582912000, some 2, false⟩,
    ⟨12, 14680064000, some 2, false⟩,
    ⟨13, 14680064000, some 3, false⟩,
    ⟨14, 14680064000, some 2, false⟩,
    ⟨15, 14680064000, some 3, false⟩,
    ⟨2, 23068672000, none, false⟩,
    ⟨5, 23068672000, none, false⟩,
    ⟨10, 23068672000, none, false⟩,
    ⟨18, 29360128000, some 1, false⟩,
    ⟨6, 37748736000, none, false⟩,
    ⟨7, 37748736000, none, false⟩,
    ⟨11, 37748736000, none, false⟩,
    ⟨17, 37748736000, some 2, false⟩,
    ⟨19, 37748736000, none, false⟩]

/-- Reglament, del 3 d’agost del 2016, relatiu a la protecció dels animals en el moment de la matança

20 remisiones internas, 0 no resuelven. -/
theorem «R20160803A».remisiones : bienFormada «R20160803A» = true ∧ fallos «R20160803A» = [] := by
  decide +kernel

end AdLaw.Normas
