import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 25/2013, del 28 de novembre, de dissolució de la residència per a la tercera edat Solà d’Enclar (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2013025» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩]
  citas := []

/-- Llei 25/2013, del 28 de novembre, de dissolució de la residència per a la tercera edat Solà d’Enclar

0 remisiones internas, 0 no resuelven. -/
theorem «L2013025».remisiones : bienFormada «L2013025» = true ∧ fallos «L2013025» = [] := by
  decide +kernel

end AdLaw.Normas
