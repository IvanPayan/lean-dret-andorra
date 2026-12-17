import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 21 d'octubre del 2026, del finançament públic per part de la Caixa Andorrana de Seguretat Social de la prestació d’oxigenoteràpia hiperbàrica (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20261021H» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨0, 4194304000, some 2, true⟩,
    ⟨1, 4194304000, none, false⟩]

/-- Reglament, del 21 d'octubre del 2026, del finançament públic per part de la Caixa Andorrana de Seguretat Social de la prestació d’oxigenoteràpia hiperbàrica

2 remisiones internas, 0 no resuelven. -/
theorem «R20261021H».remisiones : bienFormada «R20261021H» = true ∧ fallos «R20261021H» = [] := by
  decide +kernel

end AdLaw.Normas
