import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 28 de novembre del 2012, regulador del procediment d’obtenció i règim jurídic dels títols habilitants per l’ús privatiu de les freqüències incloses dins de les bandes 146-174,075 MHz i 406-470 MHz (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20121128A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩]
  citas := [
    ⟨0, 14680064000, none, false⟩]

/-- Reglament, del 28 de novembre del 2012, regulador del procediment d’obtenció i règim jurídic dels títols habilitants per l’ús privatiu de les freqüències incloses dins de les bandes 146-174,075 MHz i 406-470 MHz (Text refós sense caràcter oficial)

1 remisiones internas, 0 no resuelven. -/
theorem «R20121128A».remisiones : bienFormada «R20121128A» = true ∧ fallos «R20121128A» = [] := by
  decide +kernel

end AdLaw.Normas
