import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei d'universitats, del 30 de juliol de 1997 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-16) -/
def «L19970730A» : Norma where
  articulos := [
    ⟨16777216000, [], false, true⟩]
  citas := []

/-- Llei d'universitats, del 30 de juliol de 1997 (Text refós sense caràcter oficial)

0 remisiones internas, 0 no resuelven. -/
theorem «L19970730A».remisiones : bienFormada «L19970730A» = true ∧ fallos «L19970730A» = [] := by
  decide +kernel

end AdLaw.Normas
