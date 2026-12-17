import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 28 de gener del 2026, del Pla d’immunitzacions sistemàtiques de l’adult (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20260128B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, false⟩]

/-- Reglament, del 28 de gener del 2026, del Pla d’immunitzacions sistemàtiques de l’adult

1 remisiones internas, 0 no resuelven. -/
theorem «R20260128B».remisiones : bienFormada «R20260128B» = true ∧ fallos «R20260128B» = [] := by
  decide +kernel

end AdLaw.Normas
