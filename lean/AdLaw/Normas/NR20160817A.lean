import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 17 d’agost del 2016, regulador de les enceses de foc (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20160817A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4], false, true⟩]
  citas := [
    ⟨9, 6291456000, some 4, true⟩,
    ⟨10, 6291456000, none, true⟩,
    ⟨12, 6291456000, none, true⟩,
    ⟨17, 6291456000, none, true⟩,
    ⟨5, 10485760000, none, true⟩,
    ⟨7, 10485760000, none, true⟩,
    ⟨8, 10485760000, none, true⟩,
    ⟨13, 12582912000, none, true⟩,
    ⟨15, 12582912000, none, true⟩,
    ⟨14, 14680064000, none, true⟩,
    ⟨16, 14680064000, none, true⟩,
    ⟨0, 16777216000, none, true⟩,
    ⟨3, 16777216000, none, true⟩,
    ⟨11, 16777216000, none, true⟩,
    ⟨1, 18874368000, none, true⟩,
    ⟨4, 18874368000, none, true⟩,
    ⟨2, 23068672000, none, true⟩,
    ⟨6, 23068672000, none, true⟩]

/-- Reglament, del 17 d’agost del 2016, regulador de les enceses de foc (Text refós sense caràcter oficial)

18 remisiones internas, 0 no resuelven. -/
theorem «R20160817A».remisiones : bienFormada «R20160817A» = true ∧ fallos «R20160817A» = [] := by
  decide +kernel

end AdLaw.Normas
