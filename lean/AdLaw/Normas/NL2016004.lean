import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 4/2016, del 10 de març, de foment del vehicle elèctric (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2016004» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩]
  citas := []

/-- Llei 4/2016, del 10 de març, de foment del vehicle elèctric (Text refós sense caràcter oficial)

0 remisiones internas, 0 no resuelven. -/
theorem «L2016004».remisiones : bienFormada «L2016004» = true ∧ fallos «L2016004» = [] := by
  decide +kernel

end AdLaw.Normas
