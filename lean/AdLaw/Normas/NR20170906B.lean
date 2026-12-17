import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 6 de setembre del 2017, regulador de les pràctiques formatives en el centre escolar de la societat Formand, SL, conegut amb el nom de Vatel Andorra (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20170906B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := []

/-- Reglament, del 6 de setembre del 2017, regulador de les pràctiques formatives en el centre escolar de la societat Formand, SL, conegut amb el nom de Vatel Andorra

0 remisiones internas, 0 no resuelven. -/
theorem «R20170906B».remisiones : bienFormada «R20170906B» = true ∧ fallos «R20170906B» = [] := by
  decide +kernel

end AdLaw.Normas
