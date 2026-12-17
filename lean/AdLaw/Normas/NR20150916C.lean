import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 16 de setembre del 2015, de regulació de la Comissió Nacional de Benestar Social (CONBS) (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20150916C» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6], false, true⟩]
  citas := []

/-- Reglament, del 16 de setembre del 2015, de regulació de la Comissió Nacional de Benestar Social (CONBS) (Text refós sense caràcter oficial)

0 remisiones internas, 0 no resuelven. -/
theorem «R20150916C».remisiones : bienFormada «R20150916C» = true ∧ fallos «R20150916C» = [] := by
  decide +kernel

end AdLaw.Normas
