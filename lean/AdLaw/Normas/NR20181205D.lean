import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 5 de desembre del 2018, regulador de les disposicions mínimes de seguretat i de la salut relatives a la manipulació manual de càrregues que comporti riscos, en particular dorsolumbars, per als treballadors (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20181205D» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [], false, true⟩]
  citas := []

/-- Reglament, del 5 de desembre del 2018, regulador de les disposicions mínimes de seguretat i de la salut relatives a la manipulació manual de càrregues que comporti riscos, en particular dorsolumbars, per als treballadors

0 remisiones internas, 0 no resuelven. -/
theorem «R20181205D».remisiones : bienFormada «R20181205D» = true ∧ fallos «R20181205D» = [] := by
  decide +kernel

end AdLaw.Normas
