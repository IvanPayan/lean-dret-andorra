import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 8 d’octubre del 2025, relatiu a l’adopció de normes tècniques de la Unió Europea aplicables en matèria de solvència, liquiditat i supervisió prudencial d’entitats bancàries i empreses d’inversió (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20251008C» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩]
  citas := [
    ⟨1, 2097152000, none, true⟩,
    ⟨2, 2097152000, none, true⟩,
    ⟨3, 2097152000, none, true⟩,
    ⟨4, 2097152000, none, true⟩,
    ⟨5, 2097152000, none, true⟩,
    ⟨6, 2097152000, none, true⟩,
    ⟨7, 2097152000, none, true⟩,
    ⟨8, 2097152000, none, true⟩,
    ⟨0, 12582912000, none, false⟩,
    ⟨9, 12582912000, none, false⟩]

/-- Reglament, del 8 d’octubre del 2025, relatiu a l’adopció de normes tècniques de la Unió Europea aplicables en matèria de solvència, liquiditat i supervisió prudencial d’entitats bancàries i empreses d’inversió

10 remisiones internas, 0 no resuelven. -/
theorem «R20251008C».remisiones : bienFormada «R20251008C» = true ∧ fallos «R20251008C» = [] := by
  decide +kernel

end AdLaw.Normas
