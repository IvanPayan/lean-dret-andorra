import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 22/2007, del 22 de novembre, relativa a la societat concessionària Centre de Tractament de Residus d'Andorra, SA (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2007022» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], true, true⟩]
  citas := []

/-- Llei 22/2007, del 22 de novembre, relativa a la societat concessionària Centre de Tractament de Residus d'Andorra, SA (Text refós sense caràcter oficial)

0 remisiones internas, 0 no resuelven. -/
theorem «L2007022».remisiones : bienFormada «L2007022» = true ∧ fallos «L2007022» = [] := by
  decide +kernel

end AdLaw.Normas
