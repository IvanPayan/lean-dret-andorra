import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, de l’11 de febrer del 2015, de funcionament intern, del règim d’incompatibilitats i de la confidencialitat dels assumptes de la Comissió Tècnica Tributària (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20150211H» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4], false, true⟩,
    ⟨6291456000, [], false, true⟩]
  citas := []

/-- Reglament, de l’11 de febrer del 2015, de funcionament intern, del règim d’incompatibilitats i de la confidencialitat dels assumptes de la Comissió Tècnica Tributària

0 remisiones internas, 0 no resuelven. -/
theorem «R20150211H».remisiones : bienFormada «R20150211H» = true ∧ fallos «R20150211H» = [] := by
  decide +kernel

end AdLaw.Normas
