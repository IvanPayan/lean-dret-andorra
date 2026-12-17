import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 25 de novembre del 2026, d’aplicació de la Llei 23/2026, del 22 d’octubre, de noves mesures temporals per fer front a l’increment dels preus dels hidrocarburs (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20261125A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩]
  citas := []

/-- Reglament, del 25 de novembre del 2026, d’aplicació de la Llei 23/2026, del 22 d’octubre, de noves mesures temporals per fer front a l’increment dels preus dels hidrocarburs

0 remisiones internas, 0 no resuelven. -/
theorem «R20261125A».remisiones : bienFormada «R20261125A» = true ∧ fallos «R20261125A» = [] := by
  decide +kernel

end AdLaw.Normas
