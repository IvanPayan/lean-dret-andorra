import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 12 de juliol del 2023, regulador del Comitè de Gestió de l’Escola de Formació de Professions Esportives i de Muntanya (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20230712C» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩]
  citas := []

/-- Reglament, del 12 de juliol del 2023, regulador del Comitè de Gestió de l’Escola de Formació de Professions Esportives i de Muntanya

0 remisiones internas, 0 no resuelven. -/
theorem «R20230712C».remisiones : bienFormada «R20230712C» = true ∧ fallos «R20230712C» = [] := by
  decide +kernel

end AdLaw.Normas
