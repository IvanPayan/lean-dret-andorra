import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 14 de gener del 2009, de modificació del Reglament de regulació de la relació laboral de caràcter especial de les persones en situació de presó provisional o que compleixen pena al Centre Penitenciari, de 29 d'octubre del 2008 (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20090114A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [], false, true⟩]
  citas := []

/-- Reglament, del 14 de gener del 2009, de modificació del Reglament de regulació de la relació laboral de caràcter especial de les persones en situació de presó provisional o que compleixen pena al Centre Penitenciari, de 29 d'octubre del 2008

0 remisiones internas, 0 no resuelven. -/
theorem «R20090114A».remisiones : bienFormada «R20090114A» = true ∧ fallos «R20090114A» = [] := by
  decide +kernel

end AdLaw.Normas
