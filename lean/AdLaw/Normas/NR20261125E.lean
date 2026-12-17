import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 25 de novembre del 2026, d’aprovació del Reglament de creació del Consell dels Drets Humans d’Andorra (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20261125E» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩]
  citas := [
    ⟨0, 10485760000, none, false⟩]

/-- Reglament, del 25 de novembre del 2026, d’aprovació del Reglament de creació del Consell dels Drets Humans d’Andorra

1 remisiones internas, 0 no resuelven. -/
theorem «R20261125E».remisiones : bienFormada «R20261125E» = true ∧ fallos «R20261125E» = [] := by
  decide +kernel

end AdLaw.Normas
