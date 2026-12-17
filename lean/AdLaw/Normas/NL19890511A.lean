import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei reguladora de l’actuació de les companyies d’assegurances, de l’11 de maig de 1989 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-16) -/
def «L19890511A» : Norma where
  articulos := [
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩]
  citas := []

/-- Llei reguladora de l’actuació de les companyies d’assegurances, de l’11 de maig de 1989 (Text refós sense caràcter oficial)

0 remisiones internas, 0 no resuelven. -/
theorem «L19890511A».remisiones : bienFormada «L19890511A» = true ∧ fallos «L19890511A» = [] := by
  decide +kernel

end AdLaw.Normas
