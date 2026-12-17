import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 5 de desembre del 2018, regulador de l’ajornament i el fraccionament del pagament dels deutes amb l’Administració general de naturalesa no tributària (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20181205E» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨0, 14680064000, none, false⟩,
    ⟨1, 18874368000, none, false⟩]

/-- Reglament, del 5 de desembre del 2018, regulador de l’ajornament i el fraccionament del pagament dels deutes amb l’Administració general de naturalesa no tributària

2 remisiones internas, 0 no resuelven. -/
theorem «R20181205E».remisiones : bienFormada «R20181205E» = true ∧ fallos «R20181205E» = [] := by
  decide +kernel

end AdLaw.Normas
