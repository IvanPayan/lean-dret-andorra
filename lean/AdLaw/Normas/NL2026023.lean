import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 23/2026, del 22 d’octubre, de noves mesures temporals per fer front a l’increment dels preus dels hidrocarburs (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2026023» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [27101245, 27101249, 271019431], false, true⟩,
    ⟨6291456000, [27101245, 27101249, 271019431], false, true⟩,
    ⟨8388608000, [27101245, 27101249, 271019431], false, true⟩,
    ⟨10485760000, [], false, true⟩]
  citas := []

/-- Llei 23/2026, del 22 d’octubre, de noves mesures temporals per fer front a l’increment dels preus dels hidrocarburs

0 remisiones internas, 0 no resuelven. -/
theorem «L2026023».remisiones : bienFormada «L2026023» = true ∧ fallos «L2026023» = [] := by
  decide +kernel

end AdLaw.Normas
