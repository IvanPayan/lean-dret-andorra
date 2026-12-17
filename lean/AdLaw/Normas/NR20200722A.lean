import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 22 de juliol del 2020, de la Comissió de Seguiment Sociosanitari SARS-CoV-2/2020 en l’àmbit sociosanitari (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20200722A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := []

/-- Reglament, del 22 de juliol del 2020, de la Comissió de Seguiment Sociosanitari SARS-CoV-2/2020 en l’àmbit sociosanitari

0 remisiones internas, 0 no resuelven. -/
theorem «R20200722A».remisiones : bienFormada «R20200722A» = true ∧ fallos «R20200722A» = [] := by
  decide +kernel

end AdLaw.Normas
