import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 3 d’agost del 2022, de preus públics dels habitatges de protecció pública de l’edifici Casa Aristot Mora (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20220803B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩]
  citas := [
    ⟨0, 2097152000, none, false⟩]

/-- Reglament, del 3 d’agost del 2022, de preus públics dels habitatges de protecció pública de l’edifici Casa Aristot Mora

1 remisiones internas, 0 no resuelven. -/
theorem «R20220803B».remisiones : bienFormada «R20220803B» = true ∧ fallos «R20220803B» = [] := by
  decide +kernel

end AdLaw.Normas
