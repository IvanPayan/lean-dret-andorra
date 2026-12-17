import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei d'Instauració de la Jurisdicció Administrativa i Fiscal, del 7 de setembre de 1991 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-16) -/
def «L19910907A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [], false, true⟩]
  citas := []

/-- Llei d'Instauració de la Jurisdicció Administrativa i Fiscal, del 7 de setembre de 1991 (Text refós sense caràcter oficial)

0 remisiones internas, 0 no resuelven. -/
theorem «L19910907A».remisiones : bienFormada «L19910907A» = true ∧ fallos «L19910907A» = [] := by
  decide +kernel

end AdLaw.Normas
