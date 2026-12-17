import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 28 de setembre del 2016, regulador de la circulació de vehicles de transport de matèries perilloses i de vehicles agrícoles pel túnel de les Dos Valires (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20160928D» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, false⟩]

/-- Reglament, del 28 de setembre del 2016, regulador de la circulació de vehicles de transport de matèries perilloses i de vehicles agrícoles pel túnel de les Dos Valires

1 remisiones internas, 0 no resuelven. -/
theorem «R20160928D».remisiones : bienFormada «R20160928D» = true ∧ fallos «R20160928D» = [] := by
  decide +kernel

end AdLaw.Normas
