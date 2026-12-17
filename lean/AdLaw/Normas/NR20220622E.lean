import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 22 de juny del 2022, dels criteris per al desenvolupament de la producció elèctrica en instal·lacions hidroelèctriques no previstes en el marc del Pla sectorial d’infraestructures energètiques d’Andorra (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20220622E» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [], false, true⟩]
  citas := [
    ⟨0, 8388608000, none, true⟩]

/-- Reglament, del 22 de juny del 2022, dels criteris per al desenvolupament de la producció elèctrica en instal·lacions hidroelèctriques no previstes en el marc del Pla sectorial d’infraestructures energètiques d’Andorra (Text refós sense caràcter oficial)

1 remisiones internas, 0 no resuelven. -/
theorem «R20220622E».remisiones : bienFormada «R20220622E» = true ∧ fallos «R20220622E» = [] := by
  decide +kernel

end AdLaw.Normas
