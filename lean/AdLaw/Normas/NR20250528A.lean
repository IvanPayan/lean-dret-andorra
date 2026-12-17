import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 28 de maig del 2025, de les especialitats que desenvolupen els membres del Cos Penitenciari (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20250528A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6, 7], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, false⟩,
    ⟨2, 6291456000, none, false⟩,
    ⟨3, 8388608000, none, true⟩,
    ⟨4, 8388608000, some 4, false⟩,
    ⟨5, 8388608000, none, true⟩,
    ⟨1, 12582912000, none, true⟩]

/-- Reglament, del 28 de maig del 2025, de les especialitats que desenvolupen els membres del Cos Penitenciari

6 remisiones internas, 0 no resuelven. -/
theorem «R20250528A».remisiones : bienFormada «R20250528A» = true ∧ fallos «R20250528A» = [] := by
  decide +kernel

end AdLaw.Normas
