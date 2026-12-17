import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 20 de març del 2024, de transició i obertura de registre de noms de domini .ad (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20240320A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, false⟩,
    ⟨1, 10485760000, none, false⟩]

/-- Reglament, del 20 de març del 2024, de transició i obertura de registre de noms de domini .ad

2 remisiones internas, 0 no resuelven. -/
theorem «R20240320A».remisiones : bienFormada «R20240320A» = true ∧ fallos «R20240320A» = [] := by
  decide +kernel

end AdLaw.Normas
