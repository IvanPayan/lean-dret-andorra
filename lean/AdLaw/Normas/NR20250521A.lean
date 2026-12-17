import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 21 de maig del 2025, del Premi nacional a l’estudi (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20250521A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5], false, true⟩]
  citas := [
    ⟨1, 8388608000, none, true⟩,
    ⟨0, 10485760000, none, false⟩,
    ⟨2, 10485760000, none, true⟩,
    ⟨3, 10485760000, none, false⟩,
    ⟨4, 16777216000, some 2, false⟩,
    ⟨5, 16777216000, some 2, false⟩]

/-- Reglament, del 21 de maig del 2025, del Premi nacional a l’estudi

6 remisiones internas, 0 no resuelven. -/
theorem «R20250521A».remisiones : bienFormada «R20250521A» = true ∧ fallos «R20250521A» = [] := by
  decide +kernel

end AdLaw.Normas
