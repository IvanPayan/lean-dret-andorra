import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 18 de setembre del 2024, que regula la prestació audioprotètica de finançament públic per part de la Caixa Andorrana de Seguretat Social (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20240918B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4], false, true⟩]
  citas := [
    ⟨1, 6291456000, none, false⟩,
    ⟨2, 10485760000, none, false⟩,
    ⟨3, 10485760000, none, true⟩,
    ⟨0, 16777216000, none, true⟩]

/-- Reglament, del 18 de setembre del 2024, que regula la prestació audioprotètica de finançament públic per part de la Caixa Andorrana de Seguretat Social

4 remisiones internas, 0 no resuelven. -/
theorem «R20240918B».remisiones : bienFormada «R20240918B» = true ∧ fallos «R20240918B» = [] := by
  decide +kernel

end AdLaw.Normas
