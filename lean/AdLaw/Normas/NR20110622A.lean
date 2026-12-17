import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 22 de juny del 2011, de funcionament intern i del règim d’incompatibilitats de la Comissió Tècnica d’Urbanisme, del 9 de juliol del 2003 (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20110622A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5], false, true⟩]
  citas := []

/-- Reglament, del 22 de juny del 2011, de funcionament intern i del règim d’incompatibilitats de la Comissió Tècnica d’Urbanisme, del 9 de juliol del 2003

0 remisiones internas, 0 no resuelven. -/
theorem «R20110622A».remisiones : bienFormada «R20110622A» = true ∧ fallos «R20110622A» = [] := by
  decide +kernel

end AdLaw.Normas
