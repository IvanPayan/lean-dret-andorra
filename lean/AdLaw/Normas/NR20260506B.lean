import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 6 de maig del 2026, de preus públics dels habitatges destinats al recurs d’habitatge de salut mental amb suport (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20260506B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩]
  citas := [
    ⟨0, 2097152000, none, false⟩]

/-- Reglament, del 6 de maig del 2026, de preus públics dels habitatges destinats al recurs d’habitatge de salut mental amb suport

1 remisiones internas, 0 no resuelven. -/
theorem «R20260506B».remisiones : bienFormada «R20260506B» = true ∧ fallos «R20260506B» = [] := by
  decide +kernel

end AdLaw.Normas
