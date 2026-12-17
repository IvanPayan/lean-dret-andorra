import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 26 de juny del 2024, de desenvolupament del que estableix l’article 8.1.c de l’Acord monetari entre el Principat d’Andorra i la Unió Europea en relació amb la tramesa de dades estadístiques simplificades al Banc Central Europeu (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20240626B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩]
  citas := []

/-- Reglament, del 26 de juny del 2024, de desenvolupament del que estableix l’article 8.1.c de l’Acord monetari entre el Principat d’Andorra i la Unió Europea en relació amb la tramesa de dades estadístiques simplificades al Banc Central Europeu

0 remisiones internas, 0 no resuelven. -/
theorem «R20240626B».remisiones : bienFormada «R20240626B» = true ∧ fallos «R20240626B» = [] := by
  decide +kernel

end AdLaw.Normas
